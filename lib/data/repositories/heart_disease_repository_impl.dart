import '../../domain/entities/health_status.dart';
import '../../domain/entities/patient_data.dart';
import '../../domain/entities/prediction_result.dart';
import '../../domain/repositories/heart_disease_repository.dart';
import '../datasources/heart_disease_remote_datasource.dart';
import '../models/patient_data_model.dart';

class HeartDiseaseRepositoryImpl implements HeartDiseaseRepository {
  final HeartDiseaseRemoteDataSource remoteDataSource;

  HeartDiseaseRepositoryImpl({required this.remoteDataSource});

  @override
  Future<HealthStatus> checkHealth() async {
    return await remoteDataSource.checkHealth();
  }

  @override
  Future<PredictionResult> predict(PatientData patientData) async {
    final model = PatientDataModel.fromEntity(patientData);
    return await remoteDataSource.predict(model);
  }

  @override
  Future<PredictionResult> test() async {
    return await remoteDataSource.test();
  }
}
