import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';
import '../../core/errors/exceptions.dart';
import '../models/health_status_model.dart';
import '../models/patient_data_model.dart';
import '../models/prediction_result_model.dart';

abstract class HeartDiseaseRemoteDataSource {
  Future<HealthStatusModel> checkHealth();
  Future<PredictionResultModel> predict(PatientDataModel patientData);
  Future<PredictionResultModel> test();
}

class HeartDiseaseRemoteDataSourceImpl implements HeartDiseaseRemoteDataSource {
  final http.Client client;

  HeartDiseaseRemoteDataSourceImpl({required this.client});

  @override
  Future<HealthStatusModel> checkHealth() async {
    try {
      final response = await client.get(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.healthEndpoint}'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        return HealthStatusModel.fromJson(data);
      } else {
        throw ServerException('API Hatası: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw NetworkException('Bağlantı hatası: $e');
    }
  }

  @override
  Future<PredictionResultModel> predict(PatientDataModel patientData) async {
    try {
      final response = await client.post(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.predictEndpoint}'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(patientData.toJson()),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        return PredictionResultModel.fromJson(data);
      } else {
        final errorData = jsonDecode(response.body);
        final detail = errorData['detail'] ?? 'Bilinmeyen hata';
        throw ServerException('Tahmin hatası: $detail');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw NetworkException('Bağlantı hatası: $e');
    }
  }

  @override
  Future<PredictionResultModel> test() async {
    try {
      final response = await client.post(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.testEndpoint}'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        return PredictionResultModel.fromJson(data);
      } else {
        throw ServerException('API Hatası: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw NetworkException('Bağlantı hatası: $e');
    }
  }
}
