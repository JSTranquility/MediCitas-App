import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

enum UserRole {
  @JsonValue('paciente')
  paciente,
  @JsonValue('medico')
  medico,
  @JsonValue('secretario')
  secretario,
  @JsonValue('admin')
  admin,
}

@JsonSerializable()
class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final UserRole role;
  final String? cedula;
  final String? photo;
  final String? assignedDoctorId;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.cedula,
    this.photo,
    this.assignedDoctorId,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
