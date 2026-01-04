import '../../domain/entities/health_status.dart';

class HealthStatusModel extends HealthStatus {
  const HealthStatusModel({
    required super.status,
    required super.modelLoaded,
    required super.scalerLoaded,
  });

  factory HealthStatusModel.fromJson(Map<String, dynamic> json) {
    return HealthStatusModel(
      status: json['status'] as String,
      modelLoaded: json['model_loaded'] as bool,
      scalerLoaded: json['scaler_loaded'] as bool? ?? false,
    );
  }
}
