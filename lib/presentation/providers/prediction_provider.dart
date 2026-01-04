import 'package:flutter/foundation.dart';

import '../../domain/entities/patient_data.dart';
import '../../domain/entities/prediction_result.dart';
import '../../domain/repositories/heart_disease_repository.dart';

enum PredictionState { initial, loading, loaded, error }

class PredictionProvider extends ChangeNotifier {
  final HeartDiseaseRepository repository;

  PredictionProvider({required this.repository});

  PredictionState _state = PredictionState.initial;
  PredictionResult? _result;
  String? _errorMessage;

  PredictionState get state => _state;
  PredictionResult? get result => _result;
  String? get errorMessage => _errorMessage;

  Future<void> predict(PatientData patientData) async {
    _state = PredictionState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _result = await repository.predict(patientData);
      _state = PredictionState.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _state = PredictionState.error;
    }

    notifyListeners();
  }

  Future<void> testPrediction() async {
    _state = PredictionState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _result = await repository.test();
      _state = PredictionState.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _state = PredictionState.error;
    }

    notifyListeners();
  }

  void reset() {
    _state = PredictionState.initial;
    _result = null;
    _errorMessage = null;
    notifyListeners();
  }
}
