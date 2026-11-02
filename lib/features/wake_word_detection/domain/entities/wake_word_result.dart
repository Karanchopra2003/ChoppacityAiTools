class WakeWordResult {
  /// Softmax probability of class 0 (not wake word / other).
  final double probClass0;

  /// Softmax probability of class 1 (wake word / positive).
  final double probClass1;

  const WakeWordResult({
    required this.probClass0,
    required this.probClass1,
  });

  /// Probability of the wake-word class. The class index is a guess from the
  /// training setup; expose both so the UI can show which class responds.
  double probability(int wakeWordClassIndex) =>
      wakeWordClassIndex == 0 ? probClass0 : probClass1;
}
