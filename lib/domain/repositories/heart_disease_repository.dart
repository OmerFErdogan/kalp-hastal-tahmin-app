import '../entities/health_status.dart';
import '../entities/patient_data.dart';
import '../entities/prediction_result.dart';

abstract class HeartDiseaseRepository {
  Future<HealthStatus> checkHealth();
  Future<PredictionResult> predict(PatientData patientData);
  Future<PredictionResult> test();
}
