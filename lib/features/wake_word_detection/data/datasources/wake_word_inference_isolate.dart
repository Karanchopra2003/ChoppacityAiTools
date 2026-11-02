/// Background isolate that owns the ONNX session and runs inference
/// off the Flutter main thread, preventing UI jank.
///
/// Protocol
/// ────────
/// Main to Isolate  (setup)        : [WakeWordIsolateSetup]  (via Isolate.spawn)
/// Isolate to Main  (handshake)    : SendPort  (isolate's ReceivePort)
/// Isolate to Main  (model ready)  : String 'ready'
/// Isolate to Main  (model error)  : String 'error:message'
/// Main to Isolate  (inference)    : Float32List  (normalised audio window)
/// Isolate to Main  (result)       : `List<double>` [p0, p1]
/// Main to Isolate  (shutdown)     : null
library;

import 'dart:async';
import 'dart:isolate';
// import 'dart:math';
// import 'dart:typed_data';

import 'package:flutter/services.dart';
// import 'package:flutter_onnxruntime/flutter_onnxruntime.dart';

/// Data passed to the isolate at startup (must be sendable across isolates).
class WakeWordIsolateSetup {
  final SendPort mainSendPort;
  final String modelPath;
  final RootIsolateToken token;

  const WakeWordIsolateSetup({
    required this.mainSendPort,
    required this.modelPath,
    required this.token,
  });
}

/// Top-level entry point for the wake word inference isolate.
/// Must be a top-level function — closures cannot be spawned.
Future<void> wakeWordIsolateEntry(WakeWordIsolateSetup setup) async {
  // ── 1. Enable platform channels in this background isolate ─────────────
  BackgroundIsolateBinaryMessenger.ensureInitialized(setup.token);

  // ── 2. Create our own ReceivePort and hand it back to main ─────────────
  final receivePort = ReceivePort();
  setup.mainSendPort.send(receivePort.sendPort);

  // ── 3. Load the ONNX model ─────────────────────────────────────────────
/*
  OrtSession? session;
  String inputName  = 'input_values';
  String outputName = 'logits';

  try {
    final ort = OnnxRuntime();
    final options = OrtSessionOptions(
      intraOpNumThreads: 2, // enough for a mobile inference thread
      providers: [OrtProvider.CPU],
    );
    session = await ort.createSession(setup.modelPath, options: options);
    if (session.inputNames.isNotEmpty)  inputName  = session.inputNames[0];
    if (session.outputNames.isNotEmpty) outputName = session.outputNames[0];

    setup.mainSendPort.send('ready');
  } catch (e) {
    setup.mainSendPort.send('error:$e');
    receivePort.close();
    return;
  }
*/

  // ── 4. Inference loop ──────────────────────────────────────────────────
  await for (final message in receivePort) {
    // null = shutdown signal from main
    if (message == null) break;

/*
    if (message is Float32List) {
      OrtValue? input;
      OrtValue? output;
      try {
        // OrtValue.fromList accepts List<double>; Float32List is a List<double>.
        input  = await OrtValue.fromList(message, [1, message.length]);
        final results = await session.run({inputName: input});
        output = results[outputName];

        if (output == null) {
          setup.mainSendPort.send(<double>[0.5, 0.5]);
          continue;
        }

        final logits = await output.asFlattenedList();
        final double a = (logits[0] as num).toDouble();
        final double b = (logits[1] as num).toDouble();

        // Numerically-stable softmax
        final maxL = max(a, b);
        final expA = exp(a - maxL);
        final expB = exp(b - maxL);
        final p0 = expA / (expA + expB);
        final p1 = expB / (expA + expB);

        setup.mainSendPort.send(<double>[p0, p1]);
      } catch (_) {
        setup.mainSendPort.send(<double>[0.5, 0.5]);
      } finally {
        await input?.dispose();
        await output?.dispose();
      }
    }
*/
  }

  // ── 5. Clean up ────────────────────────────────────────────────────────
  // unawaited(session.close());
  receivePort.close();
}
