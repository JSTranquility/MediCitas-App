// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Doctor _$DoctorFromJson(Map<String, dynamic> json) => Doctor(
  id: json['id'] as String,
  name: json['name'] as String,
  specialty: json['specialty'] as String,
  experience: json['experience'] as String,
  photo: json['photo'] as String,
  rating: (json['rating'] as num).toDouble(),
  medicalCenter: json['medicalCenter'] as String,
  location: json['location'] as String,
  acceptedInsurance: (json['acceptedInsurance'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  availableHours: (json['availableHours'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  bio: json['bio'] as String?,
);

Map<String, dynamic> _$DoctorToJson(Doctor instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'specialty': instance.specialty,
  'experience': instance.experience,
  'photo': instance.photo,
  'rating': instance.rating,
  'medicalCenter': instance.medicalCenter,
  'location': instance.location,
  'acceptedInsurance': instance.acceptedInsurance,
  'availableHours': instance.availableHours,
  'bio': instance.bio,
};
