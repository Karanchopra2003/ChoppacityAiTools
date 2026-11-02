import 'dart:async';
import 'dart:typed_data';
import 'package:record/record.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:choppacity_ai_tools/core/utils/app_logger.dart';
import 'package:choppacity_ai_tools/features/wake_word_detection/domain/repositories/wake_word_repository.dart';
import 'package:choppacity_ai_tools/features/wake_word_detection/presentation/providers/wake_word_provider.dart';

part 'wake_word_view_model.g.dart';

class WakeWordState {
  final bool isListening;
  final bool isModelReady;
  final List<String> detectionLog;
  final String? error;

  // Live diagnostic values so the UI can show what the model is doing.
  final double lastProbClass0;
  final double lastProbClass1;
  final double lastWakeScore;  // same as lastProbClass1 — clearer name for UI
  final double lastEnergy;     // mean absolute PCM amplitude of the last window
  final int windowsProcessed;

  WakeWordState({
    this.isListening = false,
    this.isModelReady = false,
    this.detectionLog = const [],
    this.error,
    this.lastProbClass0 = 0.5,
    this.lastProbClass1 = 0.5,
    this.lastWakeScore = 0.0,
    this.lastEnergy = 0.0,
    this.windowsProcessed = 0,
  });

  WakeWordState copyWith({
    bool? isListening,
    bool? isModelReady,
    List<String>? detectionLog,
    String? error,
    double? lastProbClass0,
    double? lastProbClass1,
    double? lastWakeScore,
    double? lastEnergy,
    int? windowsProcessed,
  }) {
    return WakeWordState(
      isListening: isListening ?? this.isListening,
      isModelReady: isModelReady ?? this.isModelReady,
      detectionLog: detectionLog ?? this.detectionLog,
      error: error,
      lastProbClass0: lastProbClass0 ?? this.lastProbClass0,
      lastProbClass1: lastProbClass1 ?? this.lastProbClass1,
      lastWakeScore: lastWakeScore ?? this.lastWakeScore,
      lastEnergy: lastEnergy ?? this.lastEnergy,
      windowsProcessed: windowsProcessed ?? this.windowsProcessed,
    );
  }
}

@riverpod
class WakeWordViewModel extends _$WakeWordViewModel {
  final _audioRecorder = AudioRecorder();
  StreamSubscription<Uint8List>? _audioStreamSub;
  bool _isModelInitialized = false;
  bool _isProcessing = false;
  bool _isRequestingPermission = false;
  DateTime? _lastDetectionTime;

  // The repository is stored as a field so the same initialized instance
  // (with its ONNX session loaded) is reused across ALL inference calls.
  // Using ref.read() on every call would get an autoDisposed (reset) instance.
  WakeWordRepository? _repo;

  // Streaming parameters (16 kHz, mono, PCM16).
  static const int _windowSamples = 16000; // 1.0 s analysis window
  static const int _shiftSamples = 1600; // ~100 ms hop — finer for better phrase alignment
  static const double _detectionThreshold = 0.85;  // raised from 0.50 — avoids false positives from other speech
  static const Duration _detectionCooldown = Duration(milliseconds: 1500);

  final List<int> _sampleBuffer = [];

  @override
  WakeWordState build() {
    ref.onDispose(() {
      _stopListening();
      _audioRecorder.dispose();
      _repo?.dispose();
      _repo = null;
    });

    // Initialize model asynchronously
    _initModel();

    return WakeWordState();
  }

  Future<void> _initModel() async {
    // Read once and store — this is the instance that has initModel() called on
    // it and will have its _session/_inputName/_outputName set.
    _repo = ref.read(wakeWordRepositoryProvider);
    await _repo!.initializeModel();
    _isModelInitialized = _repo!.isModelReady;

    if (!_repo!.isModelReady) {
      state = state.copyWith(
        isModelReady: false,
        error: 'Wake word model failed to load: ${_repo!.lastInitError}',
      );
    } else {
      state = state.copyWith(isModelReady: true, error: null);
    }
  }

  Future<void> toggleListening() async {
    if (state.isListening) {
      await _stopListening();
    } else {
      await _startListening();
    }
  }

  Future<void> _startListening() async {
    if (_isRequestingPermission) return;
    
    PermissionStatus status;
    try {
      _isRequestingPermission = true;
      status = await Permission.microphone.request();
    } finally {
      _isRequestingPermission = false;
    }

    if (status != PermissionStatus.granted) {
      state = state.copyWith(error: 'Microphone permission is required.');
      return;
    }

    if (!_isModelInitialized) {
      state = state.copyWith(error: 'Model is still loading, try again in a moment.');
      return;
    }

    try {
      final stream = await _audioRecorder.startStream(
        const RecordConfig(
          encoder: AudioEncoder.pcm16bits,
          sampleRate: 16000,
          numChannels: 1,
        ),
      );

      _sampleBuffer.clear();
      state = state.copyWith(isListening: true, error: null);

      _audioStreamSub = stream.listen(
        (Uint8List data) {
          if (_isModelInitialized) {
            _bufferChunk(data);
          }
        },
        onError: (Object e) {
          AppLogger.e('Audio stream error', error: e);
          state = state.copyWith(error: 'Audio stream error: $e');
        },
        onDone: () {
          state = state.copyWith(isListening: false);
        },
      );
    } catch (e) {
      state = state.copyWith(error: 'Failed to start recording: $e');
    }
  }

  Future<void> _stopListening() async {
    await _audioStreamSub?.cancel();
    _audioStreamSub = null;
    if (await _audioRecorder.isRecording()) {
      await _audioRecorder.stop();
    }
    _sampleBuffer.clear();
    _isProcessing = false;
    state = state.copyWith(isListening: false);
  }

  void _bufferChunk(Uint8List data) {
    // PCM16 little-endian: every 2 bytes = one int16 sample.
    final byteData = ByteData.view(data.buffer, data.offsetInBytes, data.lengthInBytes);
    for (int i = 0; i < byteData.lengthInBytes - 1; i += 2) {
      _sampleBuffer.add(byteData.getInt16(i, Endian.little));
    }
    // Keep only the last window worth of samples.
    if (_sampleBuffer.length > _windowSamples) {
      _sampleBuffer.removeRange(0, _sampleBuffer.length - _windowSamples);
    }

    if (!_isProcessing && _sampleBuffer.length >= _windowSamples) {
      _isProcessing = true;
      _processWindow();
    }
  }

  Future<void> _processWindow() async {
    try {
      final window = Int16List.fromList(_sampleBuffer);
      // Use the stored _repo field — this is the same instance that had
      // initializeModel() called on it and has _session set.
      final repo = _repo;
      if (repo == null) {
        AppLogger.w('_processWindow called but _repo is null — model not ready yet.');
        return;
      }
      final result = await repo.detectWakeWord(window);

      final p0 = result.probClass0;
      final p1 = result.probClass1;
      final wakeProb = result.probability(1);

      // Calculate audio energy for the UI meter.
      double energy = 0;
      for (int i = 0; i < window.length; i++) {
        energy += window[i].abs();
      }
      energy /= window.length;

      state = state.copyWith(
        lastProbClass0: p0,
        lastProbClass1: p1,
        lastWakeScore: wakeProb,
        lastEnergy: energy,
        windowsProcessed: state.windowsProcessed + 1,
      );

      // Log every inference so `flutter run` shows what the model outputs.
      AppLogger.d(
        'WW p0=${p0.toStringAsFixed(3)} p1=${p1.toStringAsFixed(3)} '
        'wake=$wakeProb | Audio Energy: ${energy.toStringAsFixed(1)}',
      );

      if (wakeProb >= _detectionThreshold) {
        final now = DateTime.now();
        if (_lastDetectionTime == null ||
            now.difference(_lastDetectionTime!) >= _detectionCooldown) {
          _lastDetectionTime = now;
          final logEntry =
              'Wake Word Detected (${(wakeProb * 100).toStringAsFixed(0)}%) '
              'at ${now.toLocal().toString().split('.')[0]}';
          state = state.copyWith(
            detectionLog: [logEntry, ...state.detectionLog],
          );
          AppLogger.i('WAKE WORD DETECTED: ${(wakeProb * 100).toStringAsFixed(1)}%');
        }
      }
    } catch (e) {
      AppLogger.e('Wake word window processing failed', error: e);
    } finally {
      // Slide the window forward by the hop size for overlap.
      if (_sampleBuffer.length > _shiftSamples) {
        _sampleBuffer.removeRange(0, _shiftSamples);
      } else {
        _sampleBuffer.clear();
      }
      _isProcessing = false;
    }
  }
}
