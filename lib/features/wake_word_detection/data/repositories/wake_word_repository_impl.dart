import 'dart:typed_data';
import 'package:choppacity_ai_tools/features/wake_word_detection/data/datasources/wake_word_local_datasource.dart';
import 'package:choppacity_ai_tools/features/wake_word_detection/domain/entities/wake_word_result.dart';
import 'package:choppacity_ai_tools/features/wake_word_detection/domain/repositories/wake_word_repository.dart';

class WakeWordRepositoryImpl implements WakeWordRepository {
  final WakeWordLocalDataSource localDataSource;

  WakeWordRepositoryImpl(this.localDataSource);

  @override
  Future<void> initializeModel() async {
    await localDataSource.initModel();
  }

  @override
  Future<WakeWordResult> detectWakeWord(Int16List audioChunk) async {
    return await localDataSource.detectWakeWord(audioChunk);
  }

  @override
  bool get isModelReady => localDataSource.isModelReady;

  @override
  String? get lastInitError => localDataSource.lastInitError;

  @override
  void dispose() {
    localDataSource.dispose();
  }
}
