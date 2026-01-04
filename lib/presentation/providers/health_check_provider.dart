import 'package:flutter/foundation.dart';

import '../../domain/entities/health_status.dart';
import '../../domain/repositories/heart_disease_repository.dart';

enum HealthCheckState { initial, loading, loaded, error }

class HealthCheckProvider extends ChangeNotifier {
  final HeartDiseaseRepository repository;

  HealthCheckProvider({required this.repository});

  HealthCheckState _state = HealthCheckState.initial;
  HealthStatus? _healthStatus;
  String? _errorMessage;

  HealthCheckState get state => _state;
  HealthStatus? get healthStatus => _healthStatus;
  String? get errorMessage => _errorMessage;
  bool get isApiHealthy => _healthStatus?.isHealthy ?? false;

  Future<void> checkHealth() async {
    _state = HealthCheckState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _healthStatus = await repository.checkHealth();
      _state = HealthCheckState.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _state = HealthCheckState.error;
    }

    notifyListeners();
  }
}
