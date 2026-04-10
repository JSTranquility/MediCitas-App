// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String,
  role: $enumDecode(_$UserRoleEnumMap, json['role']),
  cedula: json['cedula'] as String?,
  photo: json['photo'] as String?,
  assignedDoctorId: json['assignedDoctorId'] as String?,
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'phone': instance.phone,
  'role': _$UserRoleEnumMap[instance.role]!,
  'cedula': instance.cedula,
  'photo': instance.photo,
  'assignedDoctorId': instance.assignedDoctorId,
};

const _$UserRoleEnumMap = {
  UserRole.paciente: 'paciente',
  UserRole.medico: 'medico',
  UserRole.secretario: 'secretario',
  UserRole.admin: 'admin',
};
