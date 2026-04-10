// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Appointment _$AppointmentFromJson(Map<String, dynamic> json) => Appointment(
  id: json['id'] as String,
  doctorId: json['doctorId'] as String,
  patientId: json['patientId'] as String,
  date: json['date'] as String,
  time: json['time'] as String,
  type: $enumDecode(_$ConsultationTypeEnumMap, json['type']),
  insurance: json['insurance'] as String?,
  status: $enumDecode(_$AppointmentStatusEnumMap, json['status']),
  paymentStatus: $enumDecode(_$PaymentStatusEnumMap, json['paymentStatus']),
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$AppointmentToJson(Appointment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'doctorId': instance.doctorId,
      'patientId': instance.patientId,
      'date': instance.date,
      'time': instance.time,
      'type': _$ConsultationTypeEnumMap[instance.type]!,
      'insurance': instance.insurance,
      'status': _$AppointmentStatusEnumMap[instance.status]!,
      'paymentStatus': _$PaymentStatusEnumMap[instance.paymentStatus]!,
      'notes': instance.notes,
    };

const _$ConsultationTypeEnumMap = {
  ConsultationType.presencial: 'presencial',
  ConsultationType.virtual: 'virtual',
};

const _$AppointmentStatusEnumMap = {
  AppointmentStatus.pendiente: 'PENDIENTE',
  AppointmentStatus.confirmada: 'CONFIRMADA',
  AppointmentStatus.cancelada: 'CANCELADA',
  AppointmentStatus.reprogramada: 'REPROGRAMADA',
  AppointmentStatus.enCurso: 'EN_CURSO',
  AppointmentStatus.completada: 'COMPLETADA',
  AppointmentStatus.noShow: 'NO_SHOW',
  AppointmentStatus.rechazada: 'RECHAZADA',
  AppointmentStatus.expirada: 'EXPIRADA',
  AppointmentStatus.enEspera: 'EN_ESPERA',
};

const _$PaymentStatusEnumMap = {
  PaymentStatus.pagoPendiente: 'PAGO_PENDIENTE',
  PaymentStatus.pagada: 'PAGADA',
  PaymentStatus.reembolsada: 'REEMBOLSADA',
};
