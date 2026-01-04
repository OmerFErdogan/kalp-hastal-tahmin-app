class PatientData {
  final int age;
  final int sex;
  final int chestPainType;
  final int restingBp;
  final int cholesterol;
  final int fastingBloodSugar;
  final int restingEcg;
  final int maxHeartRate;
  final int exerciseAngina;
  final double oldpeak;
  final int stSlope;
  final int ca;
  final int thal;

  const PatientData({
    required this.age,
    required this.sex,
    required this.chestPainType,
    required this.restingBp,
    required this.cholesterol,
    required this.fastingBloodSugar,
    required this.restingEcg,
    required this.maxHeartRate,
    required this.exerciseAngina,
    required this.oldpeak,
    required this.stSlope,
    this.ca = 0,
    this.thal = 0,
  });
}
