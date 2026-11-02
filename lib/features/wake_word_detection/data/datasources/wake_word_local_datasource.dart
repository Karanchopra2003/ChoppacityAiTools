import 'dart:async';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

import 'package:choppacity_ai_tools/core/utils/app_logger.dart';
import 'package:choppacity_ai_tools/features/wake_word_detection/domain/entities/wake_word_result.dart';
import 'wake_word_inference_isolate.dart';

abstract class WakeWordLocalDataSource {
  Future<void> initModel();
  Future<WakeWordResult> detectWakeWord(Int16List audioChunk);
  bool get isModelReady;
  String? get lastInitError;
  void dispose();
}

class WakeWordLocalDataSourceImpl implements WakeWordLocalDataSource {
  static const String _modelAsset    = 'assets/models/wakeword.onnx';
  static const String _modelFileName = 'wakeword.onnx';

  // ── Isolate handles ────────────────────────────────────────────────────
  Isolate?   _isolate;
  SendPort?  _isolateSendPort;  // we send audio windows here
  ReceivePort? _mainReceivePort; // we receive results here

  // ── State ──────────────────────────────────────────────────────────────
  bool    _isModelReady  = false;
  String? _lastInitError;

  /// Completer resolved by the ReceivePort listener when the next inference
  /// result arrives.  Only one inference runs at a time (guarded by the
  /// ViewModel's _isProcessing flag), so a single Completer is safe.
  Completer<WakeWordResult>? _pendingInference;

  @override
  bool    get isModelReady  => _isModelReady;
  @override
  String? get lastInitError => _lastInitError;

  // ──────────────────────────────────────────────────────────────────────
  @override
  Future<void> initModel() async {
    try {
      // 1. Copy model asset to app documents so the isolate can open it
      //    via a file path (assets are not directly path-accessible).
      final dir       = await getApplicationDocumentsDirectory();
      final modelFile = File('${dir.path}/$_modelFileName');
      if (!await modelFile.exists()) {
        AppLogger.i('Copying wake word model to app documents…');
        final data = await rootBundle.load(_modelAsset);
        await modelFile.writeAsBytes(
          data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
          flush: true,
        );
      }

      // 2. Set up the ReceivePort on the main isolate.
      _mainReceivePort = ReceivePort();

      // 3. Completers used during the handshake.
      final handshakeCompleter = Completer<void>();

      _mainReceivePort!.listen((message) {
        if (message is SendPort) {
          // Isolate sent us its own SendPort so we can forward audio windows.
          _isolateSendPort = message;
        } else if (message is String && message == 'ready') {
          // Model loaded inside the isolate.
          _isModelReady = true;
          if (!handshakeCompleter.isCompleted) handshakeCompleter.complete();
          AppLogger.i('Wake word inference isolate is ready.');
        } else if (message is String && message.startsWith('error:')) {
          // Model failed to load inside the isolate.
          _lastInitError = message.substring(6);
          _isModelReady  = false;
          if (!handshakeCompleter.isCompleted) {
            handshakeCompleter.completeError(_lastInitError!);
          }
          AppLogger.e('Wake word isolate error: $_lastInitError');
        } else if (message is List) {
          // Inference result — [p0, p1].
          final p0 = (message[0] as num).toDouble();
          final p1 = (message[1] as num).toDouble();
          _pendingInference?.complete(
            WakeWordResult(probClass0: p0, probClass1: p1),
          );
          _pendingInference = null;
        }
      });

      // 4. Spawn the background isolate.
      //    RootIsolateToken lets the isolate use platform channels.
      final token = RootIsolateToken.instance!;
      _isolate = await Isolate.spawn(
        wakeWordIsolateEntry,
        WakeWordIsolateSetup(
          mainSendPort: _mainReceivePort!.sendPort,
          modelPath:    modelFile.path,
          token:        token,
        ),
        debugName: 'WakeWordInferenceIsolate',
      );

      // 5. Wait until the isolate signals 'ready' (or 'error:…').
      await handshakeCompleter.future;
    } catch (e) {
      _lastInitError = '$e';
      _isModelReady  = false;
      AppLogger.e('Failed to start wake word isolate', error: e);
    }
  }

  // ──────────────────────────────────────────────────────────────────────
  @override
  Future<WakeWordResult> detectWakeWord(Int16List audioChunk) async {
    if (!_isModelReady || _isolateSendPort == null || audioChunk.isEmpty) {
      return const WakeWordResult(probClass0: 0.5, probClass1: 0.5);
    }

    // ── Convert PCM-16 → float32 ─────────────────────────────────────────
    final samples = Float32List(audioChunk.length);
    for (int i = 0; i < audioChunk.length; i++) {
      samples[i] = audioChunk[i] / 32768.0;
    }

    // ── Clip correction only ──────────────────────────────────────────────
    // Only rescale if the mic actually saturated (samples hit ±1.0).
    // Amplifying ALL speech to 0.9 peak made any word look like "Hey TT"
    // because the model was trained on raw-amplitude audio.
    double peakAbs = 0.0;
    for (final s in samples) {
      final abs = s < 0 ? -s : s;
      if (abs > peakAbs) peakAbs = abs;
    }
    if (peakAbs > 0.92) {
      // Actual clipping detected — scale down to 0.9 to remove saturation
      final scale = 0.9 / peakAbs;
      for (int i = 0; i < samples.length; i++) {
        samples[i] = samples[i] * scale;
      }
    }
    // For normal speech (peakAbs 0.05–0.9): no rescaling — keep original amplitude.

    AppLogger.d(
      'Sending to isolate: shape=[1,${samples.length}] '
      'peak_raw=${peakAbs.toStringAsFixed(3)}',
    );

    // ── Fire off inference in the background isolate ──────────────────────
    _pendingInference = Completer<WakeWordResult>();
    // Float32List is a TypedData — Dart transfers it efficiently.
    _isolateSendPort!.send(samples);
    return _pendingInference!.future;
  }

  // ──────────────────────────────────────────────────────────────────────
  @override
  void dispose() {
    // Send shutdown signal then hard-kill in case the isolate is mid-inference.
    _isolateSendPort?.send(null);
    _isolate?.kill(priority: Isolate.beforeNextEvent);
    _mainReceivePort?.close();

    _isolate         = null;
    _isolateSendPort = null;
    _mainReceivePort = null;
    _isModelReady    = false;
    _pendingInference?.completeError('DataSource disposed');
    _pendingInference = null;
  }
}
