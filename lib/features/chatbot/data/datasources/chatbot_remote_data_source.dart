import 'dart:convert';

import 'package:dio/dio.dart';

class ChatbotRemoteDataSource {
  ChatbotRemoteDataSource(this._dio);

  final Dio _dio;

  // Existing non-streaming method (kept for compatibility).
  Future<String> sendMessage(
    String message, {
    required List<Map<String, String>> history,
  }) async {
    final response = await _dio.post(
      '/chat',
      data: {'message': message, 'history': history},
    );

    return response.data['reply'] as String;
  }

  // New streaming method.
  Stream<String> streamMessage(
    String message, {
    required List<Map<String, String>> history,
  }) async* {
    final response = await _dio.post<ResponseBody>(
      '/chat/stream',
      data: {'message': message, 'history': history},
      options: Options(responseType: ResponseType.stream),
    );

    final responseBody = response.data;

    if (responseBody == null) {
      throw Exception('Empty streaming response.');
    }

    var completed = false;

    final lines = responseBody.stream
        .cast<List<int>>()
        .transform(utf8.decoder)
        .transform(const LineSplitter());

    await for (final line in lines) {
      if (line.trim().isEmpty) continue;

      final event = jsonDecode(line) as Map<String, dynamic>;
      final eventType = event['type'];

      if (eventType == 'chunk') {
        final content = event['content'] as String?;

        if (content != null && content.isNotEmpty) {
          yield content;
        }
      } else if (eventType == 'done') {
        completed = true;
        break;
      } else if (eventType == 'error') {
        throw Exception(event['message'] ?? 'AI response was interrupted.');
      }
    }

    if (!completed) {
      throw Exception('The AI response ended unexpectedly.');
    }
  }
}
