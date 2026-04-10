import 'package:flutter/material.dart';

class DemoMedicalRecord {
  const DemoMedicalRecord({
    required this.id,
    required this.title,
    required this.dateLabel,
    required this.doctorName,
    required this.diagnosis,
    required this.observations,
    required this.treatment,
    required this.recommendations,
    required this.followUp,
    required this.medications,
    required this.summary,
  });

  final String id;
  final String title;
  final String dateLabel;
  final String doctorName;
  final String diagnosis;
  final String observations;
  final String treatment;
  final String recommendations;
  final String followUp;
  final List<String> medications;
  final String summary;
}

class DemoPrescriptionItem {
  const DemoPrescriptionItem({
    required this.name,
    required this.dose,
    required this.frequency,
    required this.duration,
  });

  final String name;
  final String dose;
  final String frequency;
  final String duration;
}

class DemoPrescription {
  const DemoPrescription({
    required this.id,
    required this.dateLabel,
    required this.doctorName,
    required this.instructions,
    required this.items,
  });

  final String id;
  final String dateLabel;
  final String doctorName;
  final String instructions;
  final List<DemoPrescriptionItem> items;
}

class DemoReferral {
  const DemoReferral({
    required this.id,
    required this.dateLabel,
    required this.specialty,
    required this.doctorName,
    required this.note,
    required this.statusLabel,
    required this.reason,
  });

  final String id;
  final String dateLabel;
  final String specialty;
  final String doctorName;
  final String note;
  final String statusLabel;
  final String reason;
}

class DemoMetric {
  const DemoMetric({
    required this.label,
    required this.value,
    required this.hint,
  });

  final String label;
  final String value;
  final String hint;
}

class DemoLabResult {
  const DemoLabResult({
    required this.id,
    required this.title,
    required this.dateLabel,
    required this.source,
    required this.statusLabel,
    required this.summary,
    required this.metrics,
  });

  final String id;
  final String title;
  final String dateLabel;
  final String source;
  final String statusLabel;
  final String summary;
  final List<DemoMetric> metrics;
}

class DemoDocument {
  const DemoDocument({
    required this.id,
    required this.title,
    required this.typeLabel,
    required this.dateLabel,
    required this.description,
    required this.statusLabel,
  });

  final String id;
  final String title;
  final String typeLabel;
  final String dateLabel;
  final String description;
  final String statusLabel;
}

class DemoPayment {
  const DemoPayment({
    required this.id,
    required this.title,
    required this.amountLabel,
    required this.methodLabel,
    required this.dateLabel,
    required this.statusLabel,
  });

  final String id;
  final String title;
  final String amountLabel;
  final String methodLabel;
  final String dateLabel;
  final String statusLabel;
}

class DemoAppointmentCardData {
  const DemoAppointmentCardData({
    required this.id,
    required this.doctorName,
    required this.specialty,
    required this.medicalCenter,
    required this.location,
    required this.dateLabel,
    required this.timeLabel,
    required this.statusLabel,
    required this.typeLabel,
    required this.insurance,
    required this.reason,
    required this.feeLabel,
    required this.doctorPhotoUrl,
    this.record,
    this.prescription,
    this.referral,
    this.labResults = const [],
    this.documents = const [],
    this.payments = const [],
  });

  final String id;
  final String doctorName;
  final String specialty;
  final String medicalCenter;
  final String location;
  final String dateLabel;
  final String timeLabel;
  final String statusLabel;
  final String typeLabel;
  final String insurance;
  final String reason;
  final String feeLabel;
  final String doctorPhotoUrl;
  final DemoMedicalRecord? record;
  final DemoPrescription? prescription;
  final DemoReferral? referral;
  final List<DemoLabResult> labResults;
  final List<DemoDocument> documents;
  final List<DemoPayment> payments;
}

class DemoTimelineEvent {
  const DemoTimelineEvent({
    required this.title,
    required this.description,
    required this.dateLabel,
    required this.categoryLabel,
  });

  final String title;
  final String description;
  final String dateLabel;
  final String categoryLabel;
}

class DemoPatientProfile {
  const DemoPatientProfile({
    required this.id,
    required this.name,
    required this.ageLabel,
    required this.phone,
    required this.location,
    required this.insurance,
    required this.riskLabel,
    required this.lastVisitLabel,
    required this.nextVisitLabel,
    required this.avatarUrl,
    required this.summary,
    required this.conditions,
    required this.records,
    required this.labResults,
    required this.documents,
    required this.prescriptions,
    required this.referrals,
    required this.timeline,
  });

  final String id;
  final String name;
  final String ageLabel;
  final String phone;
  final String location;
  final String insurance;
  final String riskLabel;
  final String lastVisitLabel;
  final String nextVisitLabel;
  final String avatarUrl;
  final String summary;
  final List<String> conditions;
  final List<DemoMedicalRecord> records;
  final List<DemoLabResult> labResults;
  final List<DemoDocument> documents;
  final List<DemoPrescription> prescriptions;
  final List<DemoReferral> referrals;
  final List<DemoTimelineEvent> timeline;
}

class DemoChatMessage {
  const DemoChatMessage({
    required this.text,
    required this.fromMe,
    required this.timeLabel,
  });

  final String text;
  final bool fromMe;
  final String timeLabel;
}

class DemoConversation {
  const DemoConversation({
    required this.id,
    required this.name,
    required this.roleLabel,
    required this.avatarUrl,
    required this.lastMessage,
    required this.timeLabel,
    required this.unreadCount,
    required this.messages,
  });

  final String id;
  final String name;
  final String roleLabel;
  final String avatarUrl;
  final String lastMessage;
  final String timeLabel;
  final int unreadCount;
  final List<DemoChatMessage> messages;
}

class DemoScheduleEntry {
  const DemoScheduleEntry({
    required this.timeLabel,
    required this.patientName,
    required this.reason,
    required this.statusLabel,
    required this.room,
  });

  final String timeLabel;
  final String patientName;
  final String reason;
  final String statusLabel;
  final String room;
}

class DemoScheduleDay {
  const DemoScheduleDay({required this.dateLabel, required this.entries});

  final String dateLabel;
  final List<DemoScheduleEntry> entries;
}

class DemoNotificationItem {
  const DemoNotificationItem({
    required this.title,
    required this.body,
    required this.timeLabel,
    required this.categoryLabel,
    required this.priorityColor,
    required this.read,
  });

  final String title;
  final String body;
  final String timeLabel;
  final String categoryLabel;
  final Color priorityColor;
  final bool read;
}

class DemoChecklistItem {
  const DemoChecklistItem({
    required this.title,
    required this.description,
    required this.completed,
  });

  final String title;
  final String description;
  final bool completed;
}

const DemoMedicalRecord cardioRecord = DemoMedicalRecord(
  id: 'record-cardio-1',
  title: 'Control cardiovascular',
  dateLabel: '09 Apr 2026',
  doctorName: 'Dr. Carlos Rodriguez',
  diagnosis: 'Hipertension arterial controlada',
  observations:
      'Paciente estable, sin signos de alarma y con buena adherencia.',
  treatment: 'Mantener esquema antihipertensivo actual durante 30 dias.',
  recommendations: 'Reducir sodio, monitoreo en casa y caminatas suaves.',
  followUp: 'Control en 4 semanas.',
  medications: ['Losartan 50 mg', 'Amlodipina 5 mg'],
  summary: 'Revision estable con enfoque preventivo y seguimiento cercano.',
);

const DemoMedicalRecord respiratoryRecord = DemoMedicalRecord(
  id: 'record-resp-1',
  title: 'Consulta respiratoria',
  dateLabel: '28 Mar 2026',
  doctorName: 'Dr. Juan Martinez',
  diagnosis: 'Bronquitis aguda leve',
  observations: 'Tos productiva de 3 dias sin dificultad respiratoria severa.',
  treatment: 'Hidratacion, broncodilatador de rescate y control de sintomas.',
  recommendations:
      'Reposo relativo, aumentar liquidos y reevaluar en 72 horas.',
  followUp: 'Llamada de seguimiento programada.',
  medications: ['Paracetamol 500 mg', 'Salbutamol inhalador'],
  summary: 'Caso ambulatorio sin criterios de ingreso ni alarma inmediata.',
);

const DemoPrescription cardioPrescription = DemoPrescription(
  id: 'rx-cardio-1',
  dateLabel: '09 Apr 2026',
  doctorName: 'Dr. Carlos Rodriguez',
  instructions:
      'Tomar despues del desayuno y registrar presion dos veces al dia.',
  items: [
    DemoPrescriptionItem(
      name: 'Losartan',
      dose: '50 mg',
      frequency: 'Cada 24 horas',
      duration: '30 dias',
    ),
    DemoPrescriptionItem(
      name: 'Amlodipina',
      dose: '5 mg',
      frequency: 'Cada 24 horas',
      duration: '30 dias',
    ),
  ],
);

const DemoPrescription respiratoryPrescription = DemoPrescription(
  id: 'rx-resp-1',
  dateLabel: '28 Mar 2026',
  doctorName: 'Dr. Juan Martinez',
  instructions: 'Usar inhalador solo si presenta tos o silbido respiratorio.',
  items: [
    DemoPrescriptionItem(
      name: 'Paracetamol',
      dose: '500 mg',
      frequency: 'Cada 8 horas',
      duration: '3 dias',
    ),
    DemoPrescriptionItem(
      name: 'Salbutamol',
      dose: '2 inhalaciones',
      frequency: 'Cada 6 horas si es necesario',
      duration: '5 dias',
    ),
  ],
);

const DemoReferral nutritionReferral = DemoReferral(
  id: 'ref-nutri-1',
  dateLabel: '09 Apr 2026',
  specialty: 'Nutricion',
  doctorName: 'Dra. Laura Medina',
  note: 'Evaluar plan alimenticio cardioprotector y perdida de peso gradual.',
  statusLabel: 'Referido',
  reason: 'Apoyo para control cardiovascular a largo plazo.',
);

const DemoLabResult bloodPanelResult = DemoLabResult(
  id: 'lab-blood-1',
  title: 'Panel general de sangre',
  dateLabel: '08 Apr 2026',
  source: 'Laboratorio Central',
  statusLabel: 'Revisado',
  summary: 'Perfil estable con colesterol LDL ligeramente por encima de meta.',
  metrics: [
    DemoMetric(label: 'Glucosa', value: '98 mg/dL', hint: 'Dentro de rango'),
    DemoMetric(label: 'LDL', value: '118 mg/dL', hint: 'Vigilar'),
    DemoMetric(label: 'Creatinina', value: '0.9 mg/dL', hint: 'Normal'),
  ],
);

const DemoLabResult chestXrayResult = DemoLabResult(
  id: 'lab-xray-1',
  title: 'Radiografia de torax',
  dateLabel: '28 Mar 2026',
  source: 'Imagenes Medicas SD',
  statusLabel: 'Disponible',
  summary:
      'Sin consolidaciones. Hallazgos compatibles con proceso bronquial leve.',
  metrics: [
    DemoMetric(label: 'Pulmones', value: 'Sin infiltrados', hint: 'Estable'),
    DemoMetric(label: 'Corazon', value: 'Tamano conservado', hint: 'Normal'),
  ],
);

const DemoDocument insuranceCardDocument = DemoDocument(
  id: 'doc-insurance-1',
  title: 'Tarjeta de seguro',
  typeLabel: 'Cobertura',
  dateLabel: '01 Apr 2026',
  description: 'ARS Humano vigente con cobertura ambulatoria y laboratorios.',
  statusLabel: 'Activo',
);

const DemoDocument invoiceDocument = DemoDocument(
  id: 'doc-invoice-1',
  title: 'Factura consulta abril',
  typeLabel: 'Factura',
  dateLabel: '09 Apr 2026',
  description: 'Comprobante de consulta y copago emitido automaticamente.',
  statusLabel: 'Pagado',
);

const DemoPayment paidConsultation = DemoPayment(
  id: 'pay-1',
  title: 'Consulta cardiologia',
  amountLabel: 'RD\$ 2,500',
  methodLabel: 'Tarjeta Visa',
  dateLabel: '09 Apr 2026',
  statusLabel: 'Pagado',
);

const DemoPayment pendingCopay = DemoPayment(
  id: 'pay-2',
  title: 'Copago ginecologia',
  amountLabel: 'RD\$ 800',
  methodLabel: 'Pago en recepcion',
  dateLabel: '18 Apr 2026',
  statusLabel: 'Pendiente',
);

final List<DemoAppointmentCardData> demoPatientAppointments = [
  const DemoAppointmentCardData(
    id: 'apt-demo-1',
    doctorName: 'Dr. Carlos Rodriguez',
    specialty: 'Cardiologia',
    medicalCenter: 'Centro Medico Dominicano',
    location: 'Santo Domingo',
    dateLabel: '15 Apr 2026',
    timeLabel: '10:00 AM',
    statusLabel: 'Confirmada',
    typeLabel: 'Presencial',
    insurance: 'ARS Humano',
    reason: 'Seguimiento de presion arterial',
    feeLabel: 'RD\$ 2,500',
    doctorPhotoUrl: 'https://i.pravatar.cc/300?u=doctor-carlos',
    documents: [insuranceCardDocument],
    payments: [paidConsultation],
  ),
  const DemoAppointmentCardData(
    id: 'apt-demo-2',
    doctorName: 'Dr. Juan Martinez',
    specialty: 'Medicina general',
    medicalCenter: 'Hospital San Rafael',
    location: 'Santo Domingo',
    dateLabel: '28 Mar 2026',
    timeLabel: '02:00 PM',
    statusLabel: 'Completada',
    typeLabel: 'Virtual',
    insurance: 'ARS Palic',
    reason: 'Tos persistente y fiebre baja',
    feeLabel: 'RD\$ 1,800',
    doctorPhotoUrl: 'https://i.pravatar.cc/300?u=doctor-juan',
    record: respiratoryRecord,
    prescription: respiratoryPrescription,
    labResults: [chestXrayResult],
    documents: [invoiceDocument],
    payments: [paidConsultation],
  ),
  const DemoAppointmentCardData(
    id: 'apt-demo-3',
    doctorName: 'Dra. Ana Santos',
    specialty: 'Ginecologia',
    medicalCenter: 'Centro de Salud Femenina',
    location: 'Santo Domingo',
    dateLabel: '18 Apr 2026',
    timeLabel: '09:30 AM',
    statusLabel: 'Pendiente',
    typeLabel: 'Presencial',
    insurance: 'ARS Universal',
    reason: 'Chequeo anual preventivo',
    feeLabel: 'RD\$ 3,200',
    doctorPhotoUrl: 'https://i.pravatar.cc/300?u=doctor-ana',
    documents: [insuranceCardDocument],
    payments: [pendingCopay],
  ),
  const DemoAppointmentCardData(
    id: 'apt-demo-4',
    doctorName: 'Dr. Carlos Rodriguez',
    specialty: 'Cardiologia',
    medicalCenter: 'Centro Medico Dominicano',
    location: 'Santo Domingo',
    dateLabel: '09 Apr 2026',
    timeLabel: '10:00 AM',
    statusLabel: 'Completada',
    typeLabel: 'Presencial',
    insurance: 'ARS Humano',
    reason: 'Control cardiovascular',
    feeLabel: 'RD\$ 2,500',
    doctorPhotoUrl: 'https://i.pravatar.cc/300?u=doctor-carlos-2',
    record: cardioRecord,
    prescription: cardioPrescription,
    referral: nutritionReferral,
    labResults: [bloodPanelResult],
    documents: [insuranceCardDocument, invoiceDocument],
    payments: [paidConsultation],
  ),
];

final List<DemoPatientProfile> demoDoctorPatients = [
  const DemoPatientProfile(
    id: 'patient-1',
    name: 'Juan Perez',
    ageLabel: '55 anos',
    phone: '809-555-0001',
    location: 'Santo Domingo',
    insurance: 'ARS Humano',
    riskLabel: 'Monitoreo',
    lastVisitLabel: '09 Apr 2026',
    nextVisitLabel: '15 Apr 2026',
    avatarUrl: 'https://i.pravatar.cc/300?u=juan-perez',
    summary:
        'Paciente cronico estable con seguimiento cardiovascular y buen apego.',
    conditions: ['Hipertension', 'Dislipidemia leve'],
    records: [cardioRecord, respiratoryRecord],
    labResults: [bloodPanelResult],
    documents: [insuranceCardDocument, invoiceDocument],
    prescriptions: [cardioPrescription],
    referrals: [nutritionReferral],
    timeline: [
      DemoTimelineEvent(
        title: 'Consulta completada',
        description:
            'Se cerro consulta y se habilito historial medico post cita.',
        dateLabel: '09 Apr 2026',
        categoryLabel: 'Consulta',
      ),
      DemoTimelineEvent(
        title: 'Panel de sangre revisado',
        description: 'LDL ligeramente alto, se recomendo ajuste nutricional.',
        dateLabel: '08 Apr 2026',
        categoryLabel: 'Laboratorio',
      ),
      DemoTimelineEvent(
        title: 'Referencia creada',
        description: 'Se refirio a nutricion para soporte preventivo.',
        dateLabel: '09 Apr 2026',
        categoryLabel: 'Referencia',
      ),
    ],
  ),
  const DemoPatientProfile(
    id: 'patient-2',
    name: 'Maria Garcia',
    ageLabel: '31 anos',
    phone: '809-555-0003',
    location: 'Santiago',
    insurance: 'ARS Universal',
    riskLabel: 'Seguimiento',
    lastVisitLabel: '06 Apr 2026',
    nextVisitLabel: '17 Apr 2026',
    avatarUrl: 'https://i.pravatar.cc/300?u=maria-garcia',
    summary:
        'Seguimiento regular con sintomas controlados y resultados pendientes.',
    conditions: ['Palpitaciones esporadicas'],
    records: [cardioRecord],
    labResults: [bloodPanelResult],
    documents: [insuranceCardDocument],
    prescriptions: [cardioPrescription],
    referrals: [],
    timeline: [
      DemoTimelineEvent(
        title: 'Preconsulta completada',
        description: 'Se capturaron datos basicos y motivo de consulta.',
        dateLabel: '06 Apr 2026',
        categoryLabel: 'Check-in',
      ),
      DemoTimelineEvent(
        title: 'Resultado pendiente',
        description: 'Paciente esperando revision formal del laboratorio.',
        dateLabel: '07 Apr 2026',
        categoryLabel: 'Laboratorio',
      ),
    ],
  ),
  const DemoPatientProfile(
    id: 'patient-3',
    name: 'Pedro Sanchez',
    ageLabel: '43 anos',
    phone: '809-555-0018',
    location: 'Santo Domingo',
    insurance: 'ARS Palic',
    riskLabel: 'Estable',
    lastVisitLabel: '03 Apr 2026',
    nextVisitLabel: 'Sin cita',
    avatarUrl: 'https://i.pravatar.cc/300?u=pedro-sanchez',
    summary:
        'Paciente ambulatorio, ultimo cuadro respiratorio resuelto sin complicaciones.',
    conditions: ['Bronquitis reciente'],
    records: [respiratoryRecord],
    labResults: [chestXrayResult],
    documents: [invoiceDocument],
    prescriptions: [respiratoryPrescription],
    referrals: [],
    timeline: [
      DemoTimelineEvent(
        title: 'Llamada de seguimiento',
        description: 'Sin fiebre y con mejoria clinica reportada.',
        dateLabel: '31 Mar 2026',
        categoryLabel: 'Seguimiento',
      ),
    ],
  ),
];

final List<DemoConversation> demoConversations = [
  const DemoConversation(
    id: 'chat-carlos',
    name: 'Dr. Carlos Rodriguez',
    roleLabel: 'Cardiologia',
    avatarUrl: 'https://i.pravatar.cc/300?u=chat-carlos',
    lastMessage: 'Recuerda llevar tu registro de presion a la proxima cita.',
    timeLabel: '10 min',
    unreadCount: 1,
    messages: [
      DemoChatMessage(
        text: 'Buenos dias, ya revise tus resultados generales.',
        fromMe: false,
        timeLabel: '9:20 AM',
      ),
      DemoChatMessage(
        text: 'Perfecto doctor, los llevo impresos a la consulta.',
        fromMe: true,
        timeLabel: '9:23 AM',
      ),
      DemoChatMessage(
        text: 'Recuerda llevar tu registro de presion a la proxima cita.',
        fromMe: false,
        timeLabel: '9:30 AM',
      ),
    ],
  ),
  const DemoConversation(
    id: 'chat-recepcion',
    name: 'Recepcion MediciTas',
    roleLabel: 'Secretaria',
    avatarUrl: 'https://i.pravatar.cc/300?u=chat-recepcion',
    lastMessage: 'Tu copago puede realizarse antes de llegar.',
    timeLabel: '1 h',
    unreadCount: 0,
    messages: [
      DemoChatMessage(
        text: 'Tu copago puede realizarse antes de llegar.',
        fromMe: false,
        timeLabel: '8:10 AM',
      ),
      DemoChatMessage(
        text: 'Gracias, lo hare desde la app.',
        fromMe: true,
        timeLabel: '8:15 AM',
      ),
    ],
  ),
];

final List<DemoScheduleDay> demoDoctorSchedule = [
  const DemoScheduleDay(
    dateLabel: 'Hoy',
    entries: [
      DemoScheduleEntry(
        timeLabel: '09:00 AM',
        patientName: 'Juan Perez',
        reason: 'Control cardiovascular',
        statusLabel: 'Confirmada',
        room: 'Consultorio 2',
      ),
      DemoScheduleEntry(
        timeLabel: '11:30 AM',
        patientName: 'Maria Garcia',
        reason: 'Chequeo de sintomas',
        statusLabel: 'En curso',
        room: 'Consultorio 2',
      ),
      DemoScheduleEntry(
        timeLabel: '02:00 PM',
        patientName: 'Pedro Sanchez',
        reason: 'Revision de resultados',
        statusLabel: 'Completada',
        room: 'Virtual',
      ),
    ],
  ),
  const DemoScheduleDay(
    dateLabel: 'Manana',
    entries: [
      DemoScheduleEntry(
        timeLabel: '10:00 AM',
        patientName: 'Ana Lora',
        reason: 'Primera valoracion',
        statusLabel: 'Pendiente',
        room: 'Consultorio 1',
      ),
    ],
  ),
];

final List<DemoNotificationItem> demoNotifications = [
  DemoNotificationItem(
    title: 'Cita confirmada',
    body: 'Tu consulta con Dr. Carlos Rodriguez sigue agendada para el 15 Apr.',
    timeLabel: 'Hace 20 min',
    categoryLabel: 'Citas',
    priorityColor: Colors.blue,
    read: false,
  ),
  DemoNotificationItem(
    title: 'Resultado disponible',
    body: 'Ya puedes abrir el panel general de sangre desde Resultados.',
    timeLabel: 'Hace 2 h',
    categoryLabel: 'Laboratorio',
    priorityColor: Colors.green,
    read: false,
  ),
  DemoNotificationItem(
    title: 'Pago pendiente',
    body: 'Tu copago de ginecologia sigue pendiente para la cita del 18 Apr.',
    timeLabel: 'Ayer',
    categoryLabel: 'Pagos',
    priorityColor: Colors.orange,
    read: true,
  ),
  DemoNotificationItem(
    title: 'Nueva referencia medica',
    body: 'Se agrego una referencia a nutricion en tu ultimo historial.',
    timeLabel: 'Ayer',
    categoryLabel: 'Historial',
    priorityColor: Colors.deepPurple,
    read: true,
  ),
];

const List<DemoChecklistItem> patientChecklist = [
  DemoChecklistItem(
    title: 'Agregar contacto de emergencia',
    description: 'Deja un familiar o acompanante para agilizar admision.',
    completed: true,
  ),
  DemoChecklistItem(
    title: 'Subir documento de identidad',
    description: 'Usado durante el check-in de preconsulta.',
    completed: true,
  ),
  DemoChecklistItem(
    title: 'Confirmar alergias',
    description: 'Permite mejores indicaciones al cerrar la consulta.',
    completed: false,
  ),
];

const List<DemoChecklistItem> doctorChecklist = [
  DemoChecklistItem(
    title: 'Completar bio profesional',
    description: 'Visible en el perfil publico y en reservas.',
    completed: true,
  ),
  DemoChecklistItem(
    title: 'Subir exequatur',
    description: 'Necesario para activar verificacion avanzada.',
    completed: false,
  ),
  DemoChecklistItem(
    title: 'Configurar cuenta bancaria',
    description: 'Necesaria para liquidaciones semanales.',
    completed: false,
  ),
];

DemoAppointmentCardData demoAppointmentById(String id) {
  return demoPatientAppointments.firstWhere(
    (item) => item.id == id,
    orElse: () => demoPatientAppointments.first,
  );
}

DemoPatientProfile demoPatientById(String id) {
  return demoDoctorPatients.firstWhere(
    (item) => item.id == id,
    orElse: () => demoDoctorPatients.first,
  );
}
