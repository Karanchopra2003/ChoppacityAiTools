import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:choppacity_ai_tools/features/chatbot/domain/entities/chat_message.dart';
import 'package:choppacity_ai_tools/features/chatbot/domain/entities/chat_conversation.dart';
import 'package:choppacity_ai_tools/features/chatbot/presentation/providers/chatbot_providers.dart';

part 'chatbot_view_model.g.dart';

class ChatbotState {
  const ChatbotState({
    this.messages = const [],
    this.conversations = const [],
    this.activeConversationId,
    this.isLoading = false,
    this.error,
  });

  final List<ChatMessage> messages;
  final List<ChatConversation> conversations;
  final int? activeConversationId;
  final bool isLoading;
  final String? error;

  ChatbotState copyWith({
    List<ChatMessage>? messages,
    List<ChatConversation>? conversations,
    int? activeConversationId,
    bool clearActiveConversation = false,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return ChatbotState(
      messages: messages ?? this.messages,
      conversations: conversations ?? this.conversations,
      activeConversationId: clearActiveConversation
          ? null
          : (activeConversationId ?? this.activeConversationId),
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

@riverpod
class ChatbotViewModel extends _$ChatbotViewModel {
  StreamSubscription<String>? _streamSubscription;
  Completer<void>? _streamCompleter;
  bool _stopRequested = false;

  @override
  ChatbotState build() {
    return const ChatbotState();
  }

  Future<void> loadConversations() async {
    try {
      final localDataSource = ref.read(chatbotLocalDataSourceProvider);
      final rows = await localDataSource.getConversations();

      final conversations = rows.map((row) {
        return ChatConversation(
          id: row['id'] as int,
          title: row['title'] as String,
          createdAt: DateTime.fromMillisecondsSinceEpoch(
            row['created_at'] as int,
          ),
          updatedAt: DateTime.fromMillisecondsSinceEpoch(
            row['updated_at'] as int,
          ),
        );
      }).toList();

      state = state.copyWith(conversations: conversations);
    } catch (e) {
      state = state.copyWith(error: 'Unable to load your conversations.');
    }
  }

  Future<void> startNewChat() async {
    if (state.isLoading) return;

    state = state.copyWith(
      messages: [],
      clearActiveConversation: true,
      clearError: true,
    );
  }

  Future<void> loadConversation(int conversationId) async {
    if (state.isLoading) return;

    try {
      final localDataSource = ref.read(chatbotLocalDataSourceProvider);
      final rows = await localDataSource.getMessages(conversationId);

      final messages = rows.map((row) {
        return ChatMessage(
          message: row['content'] as String,
          isUser: row['role'] == 'user',
          status: row['status'] as String? ?? 'completed',
        );
      }).toList();

      state = state.copyWith(
        messages: messages,
        activeConversationId: conversationId,
        clearError: true,
      );
    } catch (e) {
      state = state.copyWith(error: 'Unable to open this conversation.');
    }
  }

  Future<void> renameConversation({
    required int conversationId,
    required String title,
  }) async {
    final trimmedTitle = title.trim();

    if (trimmedTitle.isEmpty) return;

    try {
      final localDataSource = ref.read(chatbotLocalDataSourceProvider);

      await localDataSource.updateConversationTitle(
        conversationId: conversationId,
        title: trimmedTitle,
      );

      await loadConversations();
    } catch (e) {
      state = state.copyWith(error: 'Unable to rename this conversation.');
    }
  }

  Future<void> deleteConversation(int conversationId) async {
    try {
      final localDataSource = ref.read(chatbotLocalDataSourceProvider);

      await localDataSource.deleteConversation(conversationId);

      if (state.activeConversationId == conversationId) {
        await startNewChat();
      }

      await loadConversations();
    } catch (e) {
      state = state.copyWith(error: 'Unable to delete this conversation.');
    }
  }

  Future<void> stopGeneration() async {
    if (!state.isLoading) return;

    _stopRequested = true;

    await _streamSubscription?.cancel();

    final completer = _streamCompleter;

    if (completer != null && !completer.isCompleted) {
      completer.complete();
    }
  }

  Future<void> _generateResponse({
    required String text,
    required int conversationId,
    required List<Map<String, String>> history,
  }) async {
    final localDataSource = ref.read(chatbotLocalDataSourceProvider);
    final repository = ref.read(chatbotRepositoryProvider);

    var fullResponse = '';

    state = state.copyWith(
      messages: [
        ...state.messages,
        ChatMessage(message: '', isUser: false),
      ],
      isLoading: true,
      clearError: true,
    );

    try {
      final completer = Completer<void>();
      _streamCompleter = completer;

      _streamSubscription = repository
          .streamMessage(text, history: history)
          .listen(
            (chunk) {
              if (_stopRequested) return;

              fullResponse += chunk;

              final updatedMessages = [...state.messages];

              updatedMessages[updatedMessages.length - 1] = ChatMessage(
                message: fullResponse,
                isUser: false,
              );

              state = state.copyWith(messages: updatedMessages);
            },
            onError: (Object error, StackTrace stackTrace) {
              if (!completer.isCompleted) {
                completer.completeError(error, stackTrace);
              }
            },
            onDone: () {
              if (!completer.isCompleted) {
                completer.complete();
              }
            },
          );

      await completer.future;

      await _streamSubscription?.cancel();

      _streamSubscription = null;
      _streamCompleter = null;

      if (_stopRequested) {
        if (fullResponse.isNotEmpty) {
          await localDataSource.saveMessage(
            conversationId: conversationId,
            role: 'assistant',
            content: fullResponse,
            status: 'interrupted',
          );

          final updatedMessages = [...state.messages];

          updatedMessages[updatedMessages.length - 1] = ChatMessage(
            message: fullResponse,
            isUser: false,
            status: 'interrupted',
          );

          state = state.copyWith(messages: updatedMessages);
        } else {
          final updatedMessages = [...state.messages];

          if (updatedMessages.isNotEmpty && !updatedMessages.last.isUser) {
            updatedMessages.removeLast();
          }

          state = state.copyWith(messages: updatedMessages);
        }

        state = state.copyWith(isLoading: false);
        _stopRequested = false;

        await loadConversations();
        return;
      }

      if (fullResponse.isEmpty) {
        throw Exception('The AI returned an empty response.');
      }

      await localDataSource.saveMessage(
        conversationId: conversationId,
        role: 'assistant',
        content: fullResponse,
      );

      state = state.copyWith(isLoading: false);
      await loadConversations();
    } catch (e) {
      await _streamSubscription?.cancel();

      _streamSubscription = null;
      _streamCompleter = null;
      _stopRequested = false;

      state = state.copyWith(
        isLoading: false,
        error: 'Unable to get a response. Please try again.',
      );
    }
  }

  Future<void> sendMessage(String message) async {
    final text = message.trim();

    if (text.isEmpty || state.isLoading) return;

    _stopRequested = false;

    final previousMessages = state.messages;

    final recentMessages = previousMessages.length > 10
        ? previousMessages.sublist(previousMessages.length - 10)
        : previousMessages;

    final history = recentMessages.map((item) {
      return {
        'role': item.isUser ? 'user' : 'assistant',
        'content': item.message,
      };
    }).toList();

    state = state.copyWith(
      messages: [
        ...previousMessages,
        ChatMessage(message: text, isUser: true),
      ],
      clearError: true,
    );

    try {
      final localDataSource = ref.read(chatbotLocalDataSourceProvider);

      var conversationId = state.activeConversationId;

      if (conversationId == null) {
        conversationId = await localDataSource.createConversation();

        state = state.copyWith(activeConversationId: conversationId);

        final title = text.length > 40 ? '${text.substring(0, 40)}...' : text;

        await localDataSource.updateConversationTitle(
          conversationId: conversationId,
          title: title,
        );
      }

      await localDataSource.saveMessage(
        conversationId: conversationId,
        role: 'user',
        content: text,
      );

      await _generateResponse(
        text: text,
        conversationId: conversationId,
        history: history,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Unable to get a response. Please try again.',
      );
    }
  }

  Future<void> retryLastMessage() async {
    if (state.isLoading || state.messages.isEmpty) return;

    final messages = state.messages;

    // Find the most recent user message.
    final userIndex = messages.lastIndexWhere((item) => item.isUser);

    if (userIndex == -1) return;

    final userMessage = messages[userIndex].message;

    final conversationId = state.activeConversationId;

    if (conversationId == null) return;

    // Keep messages only up to the failed user message.
    final updatedMessages = messages.sublist(0, userIndex + 1);

    state = state.copyWith(messages: updatedMessages, clearError: true);

    // Rebuild context from messages before the latest user message.
    final history = updatedMessages
        .take(updatedMessages.length - 1)
        .where((item) => item.message.trim().isNotEmpty)
        .map((item) {
          return {
            'role': item.isUser ? 'user' : 'assistant',
            'content': item.message,
          };
        })
        .toList();

    _stopRequested = false;

    await _generateResponse(
      text: userMessage,
      conversationId: conversationId,
      history: history,
    );
  }

  Future<void> regenerateLastResponse() async {
    if (state.isLoading || state.messages.isEmpty) return;

    final messages = state.messages;

    // Find the most recent user message.
    final userIndex = messages.lastIndexWhere((item) => item.isUser);

    if (userIndex == -1) return;

    final conversationId = state.activeConversationId;

    if (conversationId == null) return;

    final userMessage = messages[userIndex].message;

    // Remove the old AI response from the visible conversation.
    final updatedMessages = messages.sublist(0, userIndex + 1);

    state = state.copyWith(messages: updatedMessages, clearError: true);

    // Rebuild conversation context without the previous AI response.
    final history = updatedMessages
        .take(updatedMessages.length - 1)
        .where((item) => item.message.trim().isNotEmpty)
        .map((item) {
          return {
            'role': item.isUser ? 'user' : 'assistant',
            'content': item.message,
          };
        })
        .toList();

    // Remove the old assistant response from SQLite.
    // We'll add a replacement once generation finishes.
    final localDataSource = ref.read(chatbotLocalDataSourceProvider);
    final rows = await localDataSource.getMessages(conversationId);

    // Find the last assistant message after the latest user message.
    final lastUserDatabaseIndex = rows.lastIndexWhere(
      (row) => row['role'] == 'user',
    );

    if (lastUserDatabaseIndex != -1 &&
        lastUserDatabaseIndex + 1 < rows.length &&
        rows[lastUserDatabaseIndex + 1]['role'] == 'assistant') {
      await localDataSource.deleteMessage(
        rows[lastUserDatabaseIndex + 1]['id'] as int,
      );
    }

    _stopRequested = false;

    await _generateResponse(
      text: userMessage,
      conversationId: conversationId,
      history: history,
    );
  }
}
