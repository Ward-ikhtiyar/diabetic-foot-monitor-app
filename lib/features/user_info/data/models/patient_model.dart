import 'package:bluetooth_projectt/app/resources/enums/diabetes_types_enums.dart';

class PatientModel {
  final String fullName;
  final int age;
  final int weight;
  final DiabetesTypes diabetesType;
  final String emergencyContact;
  const PatientModel({
    required this.fullName,
    required this.age,
    required this.weight,
    required this.diabetesType,
    required this.emergencyContact,
  });

  Map<String, dynamic> toJson() {
    return {
      "full_name": fullName,
      "age": age,
      "weight": weight,
      "diabetes_type": diabetesType,
      "emergency_contact": emergencyContact,
    };
  }
}
