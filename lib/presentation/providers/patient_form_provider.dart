import 'package:flutter/foundation.dart';

import '../../domain/entities/patient_data.dart';

class PatientFormProvider extends ChangeNotifier {
  int _age = 50;
  int _sex = 1;
  int _chestPainType = 0;
  int _restingBp = 120;
  int _cholesterol = 200;
  int _fastingBloodSugar = 0;
  int _restingEcg = 0;
  int _maxHeartRate = 150;
  int _exerciseAngina = 0;
  double _oldpeak = 0.0;
  int _stSlope = 0;
  int _ca = 0;
  int _thal = 0;

  int get age => _age;
  int get sex => _sex;
  int get chestPainType => _chestPainType;
  int get restingBp => _restingBp;
  int get cholesterol => _cholesterol;
  int get fastingBloodSugar => _fastingBloodSugar;
  int get restingEcg => _restingEcg;
  int get maxHeartRate => _maxHeartRate;
  int get exerciseAngina => _exerciseAngina;
  double get oldpeak => _oldpeak;
  int get stSlope => _stSlope;
  int get ca => _ca;
  int get thal => _thal;

  void setAge(int value) {
    _age = value;
    notifyListeners();
  }

  void setSex(int value) {
    _sex = value;
    notifyListeners();
  }

  void setChestPainType(int value) {
    _chestPainType = value;
    notifyListeners();
  }

  void setRestingBp(int value) {
    _restingBp = value;
    notifyListeners();
  }

  void setCholesterol(int value) {
    _cholesterol = value;
    notifyListeners();
  }

  void setFastingBloodSugar(int value) {
    _fastingBloodSugar = value;
    notifyListeners();
  }

  void setRestingEcg(int value) {
    _restingEcg = value;
    notifyListeners();
  }

  void setMaxHeartRate(int value) {
    _maxHeartRate = value;
    notifyListeners();
  }

  void setExerciseAngina(int value) {
    _exerciseAngina = value;
    notifyListeners();
  }

  void setOldpeak(double value) {
    _oldpeak = value;
    notifyListeners();
  }

  void setStSlope(int value) {
    _stSlope = value;
    notifyListeners();
  }

  void setCa(int value) {
    _ca = value;
    notifyListeners();
  }

  void setThal(int value) {
    _thal = value;
    notifyListeners();
  }

  PatientData toPatientData() {
    return PatientData(
      age: _age,
      sex: _sex,
      chestPainType: _chestPainType,
      restingBp: _restingBp,
      cholesterol: _cholesterol,
      fastingBloodSugar: _fastingBloodSugar,
      restingEcg: _restingEcg,
      maxHeartRate: _maxHeartRate,
      exerciseAngina: _exerciseAngina,
      oldpeak: _oldpeak,
      stSlope: _stSlope,
      ca: _ca,
      thal: _thal,
    );
  }

  void reset() {
    _age = 50;
    _sex = 1;
    _chestPainType = 0;
    _restingBp = 120;
    _cholesterol = 200;
    _fastingBloodSugar = 0;
    _restingEcg = 0;
    _maxHeartRate = 150;
    _exerciseAngina = 0;
    _oldpeak = 0.0;
    _stSlope = 0;
    _ca = 0;
    _thal = 0;
    notifyListeners();
  }
}
