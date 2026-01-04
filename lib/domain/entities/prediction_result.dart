class PredictionResult {
  final int prediction;
  final String riskLevel;
  final double healthyProbability;
  final double diseaseProbability;
  final String message;
  final List<String> recommendations;

  const PredictionResult({
    required this.prediction,
    required this.riskLevel,
    required this.healthyProbability,
    required this.diseaseProbability,
    required this.message,
    required this.recommendations,
  });

  bool get isHighRisk => prediction == 1;
}
