import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:choppacity_ai_tools/core/providers/core_providers.dart';
import 'package:choppacity_ai_tools/features/chatbot/data/datasources/chatbot_database.dart';
import 'package:choppacity_ai_tools/features/chatbot/data/datasources/chatbot_local_data_source.dart';
import 'package:choppacity_ai_tools/features/chatbot/data/datasources/chatbot_remote_data_source.dart';
import 'package:choppacity_ai_tools/features/chatbot/data/repositories/chatbot_repository_impl.dart';
import 'package:choppacity_ai_tools/features/chatbot/domain/repositories/chatbot_repository.dart';

part 'chatbot_providers.g.dart';

@riverpod
ChatbotRemoteDataSource chatbotRemoteDataSource(Ref ref) {
  return ChatbotRemoteDataSource(ref.watch(chatbotDioProvider));
}

@riverpod
ChatbotRepository chatbotRepository(Ref ref) {
  return ChatbotRepositoryImpl(ref.watch(chatbotRemoteDataSourceProvider));
}

@Riverpod(keepAlive: true)
ChatbotDatabase chatbotDatabase(Ref ref) {
  return ChatbotDatabase.instance;
}

@riverpod
ChatbotLocalDataSource chatbotLocalDataSource(Ref ref) {
  return ChatbotLocalDataSource(ref.watch(chatbotDatabaseProvider));
}
