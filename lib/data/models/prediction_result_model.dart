import '../../domain/entities/prediction_result.dart';

class PredictionResultModel extends PredictionResult {
  const PredictionResultModel({
    required super.prediction,
    required super.riskLevel,
    required super.healthyProbability,
    required super.diseaseProbability,
    required super.message,
    required super.recommendations,
  });

  factory PredictionResultModel.fromJson(Map<String, dynamic> json) {
    final probability = json['probability'] as Map<String, dynamic>;
    final recommendationsList = json['recommendation'] as List<dynamic>;

    return PredictionResultModel(
      prediction: json['prediction'] as int,
      riskLevel: json['risk_level'] as String,
      healthyProbability: (probability['healthy'] as num).toDouble(),
      diseaseProbability: (probability['disease'] as num).toDouble(),
      message: json['message'] as String,
      recommendations: recommendationsList.map((e) => e.toString()).toList(),
    );
  }
}
