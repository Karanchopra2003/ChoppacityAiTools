import 'package:choppacity_ai_tools/features/chatbot/presentation/viewmodels/chatbot_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'chat_message_tile.dart';

class ChatOverlay extends ConsumerStatefulWidget {
  const ChatOverlay({this.fullScreen = false, super.key});

  final bool fullScreen;

  @override
  ConsumerState<ChatOverlay> createState() => _ChatOverlayState();
}

class _ChatOverlayState extends ConsumerState<ChatOverlay> {
  final TextEditingController _messageController = TextEditingController();

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      ref.read(chatbotViewModelProvider.notifier).loadConversations();
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final message = _messageController.text.trim();

    if (message.isEmpty) return;

    _messageController.clear();

    ref.read(chatbotViewModelProvider.notifier).sendMessage(message);
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;

      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    });
  }

  void _startNewChat() {
    ref.read(chatbotViewModelProvider.notifier).startNewChat();
    _messageController.clear();
  }

  Future<void> _deleteConversation(
    BuildContext context,
    int conversationId,
    String title,
  ) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete conversation?'),
          content: Text(
            'Are you sure you want to delete "$title"? '
            'This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (shouldDelete != true || !context.mounted) return;

    await ref
        .read(chatbotViewModelProvider.notifier)
        .deleteConversation(conversationId);
  }

  Future<void> _renameConversation(
    BuildContext context,
    int conversationId,
    String currentTitle,
  ) async {
    final controller = TextEditingController(text: currentTitle);

    final newTitle = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Rename conversation'),
          content: TextField(
            controller: controller,
            autofocus: true,
            maxLength: 60,
            decoration: const InputDecoration(
              hintText: 'Enter conversation name',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (value) {
              Navigator.pop(dialogContext, value.trim());
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext, controller.text.trim());
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );

    if (newTitle == null || newTitle.isEmpty || !context.mounted) {
      return;
    }

    await ref
        .read(chatbotViewModelProvider.notifier)
        .renameConversation(conversationId: conversationId, title: newTitle);
  }

  Future<void> _showConversationHistory() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return Consumer(
          builder: (context, ref, child) {
            final chatState = ref.watch(chatbotViewModelProvider);
            final conversations = chatState.conversations;

            return SafeArea(
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.6,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          const Icon(Icons.history),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Text(
                              'Chat History',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(sheetContext),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1),
                    Expanded(
                      child: conversations.isEmpty
                          ? const Center(
                              child: Text('No previous conversations'),
                            )
                          : ListView.separated(
                              itemCount: conversations.length,
                              separatorBuilder: (_, __) =>
                                  const Divider(height: 1),
                              itemBuilder: (context, index) {
                                final conversation = conversations[index];

                                return ListTile(
                                  leading: const CircleAvatar(
                                    child: Icon(Icons.chat_bubble_outline),
                                  ),
                                  title: Text(
                                    conversation.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  subtitle: Text(
                                    conversation.updatedAt
                                        .toLocal()
                                        .toString()
                                        .split('.')
                                        .first,
                                  ),
                                  selected:
                                      chatState.activeConversationId ==
                                      conversation.id,

                                  trailing: PopupMenuButton<String>(
                                    onSelected: (value) {
                                      if (value == 'rename') {
                                        _renameConversation(
                                          sheetContext,
                                          conversation.id,
                                          conversation.title,
                                        );
                                      } else if (value == 'delete') {
                                        _deleteConversation(
                                          sheetContext,
                                          conversation.id,
                                          conversation.title,
                                        );
                                      }
                                    },
                                    itemBuilder: (context) => [
                                      const PopupMenuItem(
                                        value: 'rename',
                                        child: Row(
                                          children: [
                                            Icon(Icons.edit_outlined, size: 18),
                                            SizedBox(width: 10),
                                            Text('Rename'),
                                          ],
                                        ),
                                      ),
                                      const PopupMenuItem(
                                        value: 'delete',
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.delete_outline,
                                              size: 18,
                                              color: Colors.red,
                                            ),
                                            SizedBox(width: 10),
                                            Text(
                                              'Delete',
                                              style: TextStyle(
                                                color: Colors.red,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  onTap: () async {
                                    await ref
                                        .read(chatbotViewModelProvider.notifier)
                                        .loadConversation(conversation.id);

                                    if (sheetContext.mounted) {
                                      Navigator.pop(sheetContext);
                                    }
                                  },
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final chatState = ref.watch(chatbotViewModelProvider);

    ref.listen<ChatbotState>(chatbotViewModelProvider, (previous, next) {
      if (previous?.messages != next.messages ||
          previous?.isLoading != next.isLoading) {
        _scrollToBottom();
      }
    });

    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;

    return AnimatedPadding(
      duration: const Duration(milliseconds: 150),
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: SafeArea(
        top: widget.fullScreen,
        child: Container(
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: widget.fullScreen
                ? BorderRadius.zero
                : const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          height: widget.fullScreen
              ? null
              : MediaQuery.of(context).size.height * 0.75,
          child: Column(
            children: [
              // Handle bar
              if (!widget.fullScreen)
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.outlineVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: colors.primary.withValues(alpha: 0.1),
                      child: Icon(Icons.smart_toy, color: colors.primary),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Project Assistant',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            chatState.isLoading
                                ? 'Thinking...'
                                : 'Connected to AI',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: chatState.isLoading
                                  ? colors.secondary
                                  : Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Conversation history
                    IconButton(
                      tooltip: 'Chat history',
                      onPressed: _showConversationHistory,
                      icon: const Icon(Icons.history),
                    ),

                    // New chat
                    IconButton(
                      tooltip: 'New chat',
                      onPressed: chatState.isLoading ? null : _startNewChat,
                      icon: const Icon(Icons.add),
                    ),

                    // Close
                    if (!widget.fullScreen)
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                      ),
                  ],
                ),
              ),

              const Divider(),

              // Chat messages
              Expanded(
                child: ListView(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(20),
                  children: [
                    if (chatState.messages.isEmpty)
                      const ChatMessageTile(
                        message:
                            "Hello! I'm your project assistant. How can I help you today?",
                        isUser: false,
                      ),

                    ...chatState.messages.asMap().entries.map((entry) {
                      final index = entry.key;
                      final chatMessage = entry.value;

                      final lastAssistantIndex = chatState.messages
                          .lastIndexWhere((message) => !message.isUser);

                      final isLatestAssistant =
                          !chatMessage.isUser && index == lastAssistantIndex;

                      return ChatMessageTile(
                        message:
                            chatMessage.message.isEmpty &&
                                !chatMessage.isUser &&
                                chatState.isLoading
                            ? 'Thinking...'
                            : chatMessage.message,
                        isUser: chatMessage.isUser,
                        status: chatMessage.status,

                        onRetry:
                            isLatestAssistant &&
                                (chatState.error != null ||
                                    chatMessage.status == 'interrupted') &&
                                !chatState.isLoading
                            ? () {
                                ref
                                    .read(chatbotViewModelProvider.notifier)
                                    .retryLastMessage();
                              }
                            : null,

                        onRegenerate:
                            isLatestAssistant &&
                                chatMessage.message.isNotEmpty &&
                                chatMessage.status == 'completed' &&
                                chatState.error == null &&
                                !chatState.isLoading
                            ? () {
                                ref
                                    .read(chatbotViewModelProvider.notifier)
                                    .regenerateLastResponse();
                              }
                            : null,
                      );
                    }),

                    if (chatState.error != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          chatState.error!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.error,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // Message input
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => _sendMessage(),
                        decoration: InputDecoration(
                          hintText: 'Type a message...',
                          filled: true,
                          fillColor: colors.surfaceContainerHighest,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filled(
                      tooltip: chatState.isLoading
                          ? 'Stop generation'
                          : 'Send message',
                      onPressed: chatState.isLoading
                          ? () {
                              ref
                                  .read(chatbotViewModelProvider.notifier)
                                  .stopGeneration();
                            }
                          : _sendMessage,
                      icon: Icon(
                        chatState.isLoading
                            ? Icons.stop_rounded
                            : Icons.send_rounded,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
