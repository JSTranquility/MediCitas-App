import 'package:json_annotation/json_annotation.dart';

part 'doctor.g.dart';

@JsonSerializable()
class Doctor {
  final String id;
  final String name;
  final String specialty;
  final String experience;
  final String photo;
  final double rating;
  final String medicalCenter;
  final String location;
  final List<String> acceptedInsurance;
  final List<String> availableHours;
  final String? bio;

  Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.experience,
    required this.photo,
    required this.rating,
    required this.medicalCenter,
    required this.location,
    required this.acceptedInsurance,
    required this.availableHours,
    this.bio,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) => _$DoctorFromJson(json);
  Map<String, dynamic> toJson() => _$DoctorToJson(this);
}
