import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:choppacity_ai_tools/core/widgets/custom_app_bar.dart';
import 'package:choppacity_ai_tools/features/wake_word_detection/presentation/viewmodels/wake_word_view_model.dart';

class WakeWordDetectionView extends ConsumerStatefulWidget {
  const WakeWordDetectionView({super.key});

  @override
  ConsumerState<WakeWordDetectionView> createState() => _WakeWordDetectionViewState();
}

class _WakeWordDetectionViewState extends ConsumerState<WakeWordDetectionView> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _handleToggleListening(bool isCurrentlyListening) async {
    await ref.read(wakeWordViewModelProvider.notifier).toggleListening();
    // After toggling, the provider state updates, we can start/stop animation based on new state.
    // However, it's better to just let the animation run based on watching the state in build.
  }

  @override
  Widget build(BuildContext context) {
    final wakeWordState = ref.watch(wakeWordViewModelProvider);
    final isListening = wakeWordState.isListening;

    // Manage animation state based on provider
    if (isListening && !_pulseController.isAnimating) {
      _pulseController.repeat();
    } else if (!isListening && _pulseController.isAnimating) {
      _pulseController.stop();
      _pulseController.reset();
    }

    // Show error snackbar if error exists
    ref.listen(wakeWordViewModelProvider, (previous, next) {
      if (next.error != null && previous?.error != next.error) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(next.error!)));
      }
    });
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: const CustomAppBar(title: 'Wake Word Detection'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Target Wake Word Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[200]!),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFb224ef).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.record_voice_over_rounded, color: Color(0xFFb224ef)),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Target Wake Word', style: TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w600)),
                        SizedBox(height: 4),
                        Text('"Hey tt"', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text('If anyone says "Hey tt" it will detect it, otherwise it will ignore.', style: TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),

            // Pulsing Microphone Status Area
            Center(
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () => _handleToggleListening(isListening),
                    child: SizedBox(
                      height: 200,
                      width: 200,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          if (isListening)
                            ...List.generate(3, (index) {
                              return AnimatedBuilder(
                                animation: _pulseController,
                                builder: (context, child) {
                                  // Delay each ripple slightly
                                  double progress = (_pulseController.value - (index * 0.2)) % 1.0;
                                  if (progress < 0) progress += 1.0;

                                  return Transform.scale(
                                    scale: 1.0 + (progress * 1.5),
                                    child: Opacity(
                                      opacity: max(0, 1.0 - progress) * 0.4,
                                      child: Container(
                                        height: 100,
                                        width: 100,
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Color(0xFF7579ff),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            }),
                          Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: isListening
                                    ? [const Color(0xFFb224ef), const Color(0xFF7579ff)]
                                    : [Colors.grey[400]!, Colors.grey[500]!],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: (isListening ? const Color(0xFFb224ef) : Colors.grey).withValues(alpha: 0.4),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.mic_rounded,
                              size: 48,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    isListening ? 'Listening for wake word...' : 'Tap microphone to start',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: isListening ? const Color(0xFFb224ef) : Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),

            // Live Diagnostics Panel (helps debug why detection isn't firing)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[800]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.monitor_heart_rounded, color: Colors.cyanAccent, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Live Diagnostics',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _DiagRow(
                    label: 'Model status',
                    value: !wakeWordState.isModelReady
                        ? 'loading / not ready...'
                        : 'ready',
                    color: wakeWordState.isModelReady
                        ? Colors.greenAccent
                        : Colors.orangeAccent,
                  ),
                  const SizedBox(height: 8),
                  _DiagRow(
                    label: 'Windows analyzed',
                    value: '${wakeWordState.windowsProcessed}',
                    color: Colors.white,
                  ),
                  const SizedBox(height: 16),

                  // ── Live "Hey TT" confidence bar ──────────────────────
                  _LiveMeter(
                    label: 'Wake confidence',
                    value: wakeWordState.lastWakeScore,
                    threshold: 0.65,
                    valueLabel:
                        '${(wakeWordState.lastWakeScore * 100).toStringAsFixed(1)}%',
                    fillColor: wakeWordState.lastWakeScore >= 0.65
                        ? Colors.redAccent
                        : Colors.pinkAccent,
                  ),
                  const SizedBox(height: 10),

                  // ── Audio energy bar ──────────────────────────────────
                  // Energy = mean |PCM16| — speech is ~500-4000, silence < 200.
                  _LiveMeter(
                    label: 'Mic energy  (speech > 500)',
                    value: (wakeWordState.lastEnergy / 5000).clamp(0.0, 1.0),
                    valueLabel: wakeWordState.lastEnergy.toStringAsFixed(0),
                    fillColor: wakeWordState.lastEnergy > 500
                        ? Colors.greenAccent
                        : Colors.white30,
                  ),
                  const SizedBox(height: 10),

                  const _DiagRow(
                    label: 'Threshold',
                    value: '65%',
                    color: Colors.white70,
                  ),
                  if (wakeWordState.error != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      '⚠ ${wakeWordState.error!}',
                      style: const TextStyle(color: Colors.redAccent, fontSize: 12),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 48),

            // Recent Detections Log
            const Text(
              'Detection Log',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: isListening || wakeWordState.detectionLog.isNotEmpty
                  ? (wakeWordState.detectionLog.isEmpty
                      ? const Padding(
                          padding: EdgeInsets.all(32.0),
                          child: Center(
                            child: Text(
                              'Waiting for detection...',
                              style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
                            ),
                          ),
                        )
                      : ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: wakeWordState.detectionLog.length,
                          separatorBuilder: (context, index) => const Divider(),
                          itemBuilder: (context, index) {
                            return ListTile(
                              leading: const Icon(Icons.check_circle_rounded, color: Colors.green),
                              title: Text(wakeWordState.detectionLog[index]),
                            );
                          },
                        ))
                  : const Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Center(
                        child: Text(
                          'Start listening to see logs.',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DiagRow extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _DiagRow({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        ),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 13,
            fontWeight: FontWeight.bold,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}

/// Animated horizontal bar that shows a live value (0.0–1.0) with an
/// optional threshold marker line, so the user can see how close their
/// voice is to triggering detection.
class _LiveMeter extends StatelessWidget {
  final String label;
  final double value;          // 0.0 – 1.0
  final double? threshold;     // optional vertical marker line
  final String valueLabel;
  final Color fillColor;

  const _LiveMeter({
    required this.label,
    required this.value,
    required this.valueLabel,
    required this.fillColor,
    this.threshold,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style:
                    const TextStyle(color: Colors.white70, fontSize: 12)),
            Text(valueLabel,
                style: TextStyle(
                  color: fillColor,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  fontFeatures: const [FontFeature.tabularFigures()],
                )),
          ],
        ),
        const SizedBox(height: 4),
        LayoutBuilder(builder: (context, constraints) {
          final width = constraints.maxWidth;
          return Stack(
            children: [
              // Track
              Container(
                height: 8,
                width: width,
                decoration: BoxDecoration(
                  color: Colors.white12,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              // Fill — animated
              AnimatedContainer(
                duration: const Duration(milliseconds: 120),
                height: 8,
                width: (value.clamp(0.0, 1.0) * width),
                decoration: BoxDecoration(
                  color: fillColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              // Threshold marker
              if (threshold != null)
                Positioned(
                  left: (threshold! * width) - 1,
                  top: 0,
                  child: Container(
                    width: 2,
                    height: 8,
                    color: Colors.white,
                  ),
                ),
            ],
          );
        }),
      ],
    );
  }
}
