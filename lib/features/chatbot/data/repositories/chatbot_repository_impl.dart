import 'package:choppacity_ai_tools/features/chatbot/data/datasources/chatbot_remote_data_source.dart';
import 'package:choppacity_ai_tools/features/chatbot/domain/repositories/chatbot_repository.dart';

class ChatbotRepositoryImpl implements ChatbotRepository {
  ChatbotRepositoryImpl(this._remoteDataSource);

  final ChatbotRemoteDataSource _remoteDataSource;

  @override
  Future<String> sendMessage(
    String message, {
    required List<Map<String, String>> history,
  }) {
    return _remoteDataSource.sendMessage(message, history: history);
  }

  @override
  Stream<String> streamMessage(
    String message, {
    required List<Map<String, String>> history,
  }) {
    return _remoteDataSource.streamMessage(message, history: history);
  }
}
