import '../../domain/entities/patient_data.dart';

class PatientDataModel extends PatientData {
  const PatientDataModel({
    required super.age,
    required super.sex,
    required super.chestPainType,
    required super.restingBp,
    required super.cholesterol,
    required super.fastingBloodSugar,
    required super.restingEcg,
    required super.maxHeartRate,
    required super.exerciseAngina,
    required super.oldpeak,
    required super.stSlope,
    super.ca = 0,
    super.thal = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'age': age,
      'sex': sex,
      'chest_pain_type': chestPainType,
      'resting_bp': restingBp,
      'cholesterol': cholesterol,
      'fasting_blood_sugar': fastingBloodSugar,
      'resting_ecg': restingEcg,
      'max_heart_rate': maxHeartRate,
      'exercise_angina': exerciseAngina,
      'oldpeak': oldpeak,
      'st_slope': stSlope,
      'ca': ca,
      'thal': thal,
    };
  }

  factory PatientDataModel.fromEntity(PatientData entity) {
    return PatientDataModel(
      age: entity.age,
      sex: entity.sex,
      chestPainType: entity.chestPainType,
      restingBp: entity.restingBp,
      cholesterol: entity.cholesterol,
      fastingBloodSugar: entity.fastingBloodSugar,
      restingEcg: entity.restingEcg,
      maxHeartRate: entity.maxHeartRate,
      exerciseAngina: entity.exerciseAngina,
      oldpeak: entity.oldpeak,
      stSlope: entity.stSlope,
      ca: entity.ca,
      thal: entity.thal,
    );
  }
}
