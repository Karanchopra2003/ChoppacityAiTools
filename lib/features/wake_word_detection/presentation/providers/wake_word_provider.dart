import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:choppacity_ai_tools/features/wake_word_detection/data/datasources/wake_word_local_datasource.dart';
import 'package:choppacity_ai_tools/features/wake_word_detection/data/repositories/wake_word_repository_impl.dart';
import 'package:choppacity_ai_tools/features/wake_word_detection/domain/repositories/wake_word_repository.dart';

part 'wake_word_provider.g.dart';

@riverpod
WakeWordLocalDataSource wakeWordLocalDataSource(Ref ref) {
  return WakeWordLocalDataSourceImpl();
}

@riverpod
WakeWordRepository wakeWordRepository(Ref ref) {
  return WakeWordRepositoryImpl(ref.watch(wakeWordLocalDataSourceProvider));
}
