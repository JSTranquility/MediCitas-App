import 'package:json_annotation/json_annotation.dart';

part 'appointment.g.dart';

enum AppointmentStatus {
  @JsonValue('PENDIENTE')
  pendiente,
  @JsonValue('CONFIRMADA')
  confirmada,
  @JsonValue('CANCELADA')
  cancelada,
  @JsonValue('REPROGRAMADA')
  reprogramada,
  @JsonValue('EN_CURSO')
  enCurso,
  @JsonValue('COMPLETADA')
  completada,
  @JsonValue('NO_SHOW')
  noShow,
  @JsonValue('RECHAZADA')
  rechazada,
  @JsonValue('EXPIRADA')
  expirada,
  @JsonValue('EN_ESPERA')
  enEspera,
}

enum PaymentStatus {
  @JsonValue('PAGO_PENDIENTE')
  pagoPendiente,
  @JsonValue('PAGADA')
  pagada,
  @JsonValue('REEMBOLSADA')
  reembolsada,
}

enum ConsultationType {
  @JsonValue('presencial')
  presencial,
  @JsonValue('virtual')
  virtual,
}

@JsonSerializable()
class Appointment {
  final String id;
  final String doctorId;
  final String patientId;
  final String date;
  final String time;
  final ConsultationType type;
  final String? insurance;
  final AppointmentStatus status;
  final PaymentStatus paymentStatus;
  final String? notes;

  Appointment({
    required this.id,
    required this.doctorId,
    required this.patientId,
    required this.date,
    required this.time,
    required this.type,
    this.insurance,
    required this.status,
    required this.paymentStatus,
    this.notes,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) => _$AppointmentFromJson(json);
  Map<String, dynamic> toJson() => _$AppointmentToJson(this);
}
