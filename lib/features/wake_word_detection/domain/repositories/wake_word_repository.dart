import 'dart:typed_data';
import 'package:choppacity_ai_tools/features/wake_word_detection/domain/entities/wake_word_result.dart';

abstract class WakeWordRepository {
  Future<void> initializeModel();
  Future<WakeWordResult> detectWakeWord(Int16List audioChunk);
  bool get isModelReady;
  String? get lastInitError;
  void dispose();
}
