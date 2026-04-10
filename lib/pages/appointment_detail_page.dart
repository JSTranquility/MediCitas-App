import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/mock_data.dart';
import '../models/appointment.dart';

List<AppointmentFlowCase> buildDoctorAppointmentCases() {
  return [
    AppointmentFlowCase(
      appointment: Appointment(
        id: 'flow-1',
        doctorId: 'doc1',
        patientId: 'user1',
        date: '2026-04-09',
        time: '10:00',
        type: ConsultationType.presencial,
        insurance: 'ARS Humano',
        status: AppointmentStatus.confirmada,
        paymentStatus: PaymentStatus.pagada,
      ),
      patientName: 'Juan Pérez',
      patientPhone: '809-555-0001',
      patientCedula: '001-1234567-8',
      patientPhotoUrl: 'https://i.pravatar.cc/200?u=juan-perez',
      doctorName: 'Dr. Carlos Rodríguez',
      specialty: 'Cardiología',
      reason: 'Chequeo general',
    ),
    AppointmentFlowCase(
      appointment: Appointment(
        id: 'flow-2',
        doctorId: 'doc1',
        patientId: 'user2',
        date: '2026-04-09',
        time: '11:30',
        type: ConsultationType.presencial,
        insurance: 'ARS Universal',
        status: AppointmentStatus.enCurso,
        paymentStatus: PaymentStatus.pagada,
      ),
      patientName: 'María García',
      patientPhone: '809-555-0003',
      patientCedula: '001-9876543-2',
      patientPhotoUrl: 'https://i.pravatar.cc/200?u=maria-garcia',
      doctorName: 'Dr. Carlos Rodríguez',
      specialty: 'Cardiología',
      reason: 'Dolor torácico leve',
      initialPreConsultation: const PreConsultationData(
        nombreCompleto: 'María García',
        cedulaIdentidad: '001-9876543-2',
        telefono: '809-555-0003',
        fechaNacimiento: '1992-11-21',
        motivoConsulta: 'Dolor torácico leve y palpitaciones esporádicas',
      ),
      initialInternalNotes:
          'Paciente orientada, en observación. Aún sin documento clínico formal.',
    ),
    AppointmentFlowCase(
      appointment: Appointment(
        id: 'flow-3',
        doctorId: 'doc1',
        patientId: 'user3',
        date: '2026-04-09',
        time: '02:00',
        type: ConsultationType.virtual,
        insurance: 'ARS Palic',
        status: AppointmentStatus.completada,
        paymentStatus: PaymentStatus.pagada,
      ),
      patientName: 'Pedro Sánchez',
      patientPhone: '809-555-0018',
      patientCedula: '001-5577441-2',
      patientPhotoUrl: 'https://i.pravatar.cc/200?u=pedro-sanchez',
      doctorName: 'Dr. Carlos Rodríguez',
      specialty: 'Cardiología',
      reason: 'Seguimiento de hipertensión',
      initialPreConsultation: const PreConsultationData(
        nombreCompleto: 'Pedro Sánchez',
        cedulaIdentidad: '001-5577441-2',
        telefono: '809-555-0018',
        fechaNacimiento: '1978-05-14',
        motivoConsulta: 'Seguimiento de hipertensión y ajuste de medicación',
      ),
      initialInternalNotes:
          'Consulta finalizada. Se mantuvieron notas internas fuera del historial.',
      initialMedicalRecord: const MedicalRecordDraft(
        diagnostico: 'Hipertensión arterial controlada',
        observaciones:
            'Paciente estable, sin signos de alarma y con buena adherencia.',
        tratamiento: 'Mantener antihipertensivo actual y control mensual.',
        medicamentos: ['Losartán 50mg', 'Amlodipina 5mg'],
        recomendaciones:
            'Disminuir sal, continuar ejercicios suaves y monitorear presión en casa.',
        referencia: MedicalReferenceData(
          especialidad: 'Nutrición',
          nota: 'Apoyo en plan alimenticio cardioprotector.',
        ),
      ),
    ),
    AppointmentFlowCase(
      appointment: Appointment(
        id: 'flow-4',
        doctorId: 'doc1',
        patientId: 'user4',
        date: '2026-04-09',
        time: '03:30',
        type: ConsultationType.presencial,
        insurance: 'ARS Reservas',
        status: AppointmentStatus.pendiente,
        paymentStatus: PaymentStatus.pagoPendiente,
      ),
      patientName: 'Ana Lora',
      patientPhone: '809-555-7712',
      patientCedula: '001-8844123-5',
      patientPhotoUrl: 'https://i.pravatar.cc/200?u=ana-lora',
      doctorName: 'Dr. Carlos Rodríguez',
      specialty: 'Cardiología',
      reason: 'Primera valoración',
    ),
  ];
}

class AppointmentFlowCase {
  const AppointmentFlowCase({
    required this.appointment,
    required this.patientName,
    required this.patientPhone,
    required this.patientCedula,
    required this.patientPhotoUrl,
    required this.doctorName,
    required this.specialty,
    required this.reason,
    this.initialPreConsultation,
    this.initialInternalNotes = '',
    this.initialMedicalRecord,
  });

  final Appointment appointment;
  final String patientName;
  final String patientPhone;
  final String patientCedula;
  final String? patientPhotoUrl;
  final String doctorName;
  final String specialty;
  final String reason;
  final PreConsultationData? initialPreConsultation;
  final String initialInternalNotes;
  final MedicalRecordDraft? initialMedicalRecord;
}

class PreConsultationData {
  const PreConsultationData({
    required this.nombreCompleto,
    required this.cedulaIdentidad,
    required this.telefono,
    this.fechaNacimiento,
    required this.motivoConsulta,
  });

  final String nombreCompleto;
  final String cedulaIdentidad;
  final String telefono;
  final String? fechaNacimiento;
  final String motivoConsulta;
}

class MedicalReferenceData {
  const MedicalReferenceData({this.especialidad, this.doctorId, this.nota});

  final String? especialidad;
  final String? doctorId;
  final String? nota;
}

class MedicalRecordDraft {
  const MedicalRecordDraft({
    required this.diagnostico,
    required this.observaciones,
    required this.tratamiento,
    required this.medicamentos,
    required this.recomendaciones,
    this.referencia,
  });

  final String diagnostico;
  final String observaciones;
  final String tratamiento;
  final List<String> medicamentos;
  final String recomendaciones;
  final MedicalReferenceData? referencia;
}

class AppointmentDetailPage extends StatefulWidget {
  const AppointmentDetailPage({super.key, required this.caseData});

  final AppointmentFlowCase caseData;

  @override
  State<AppointmentDetailPage> createState() => _AppointmentDetailPageState();
}

class _AppointmentDetailPageState extends State<AppointmentDetailPage> {
  late AppointmentStatus _status;
  PreConsultationData? _preConsultation;
  late String _internalNotes;
  MedicalRecordDraft? _medicalRecord;

  @override
  void initState() {
    super.initState();
    _status = widget.caseData.appointment.status;
    _preConsultation = widget.caseData.initialPreConsultation;
    _internalNotes = widget.caseData.initialInternalNotes;
    _medicalRecord = widget.caseData.initialMedicalRecord;
  }

  @override
  Widget build(BuildContext context) {
    final nextActionLabel = _status == AppointmentStatus.completada
        ? (_medicalRecord == null
              ? 'Crear historial médico'
              : 'Editar historial médico')
        : _status == AppointmentStatus.enCurso
        ? 'Abrir consulta en curso'
        : 'Iniciar consulta';

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Detalle de cita',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: ElevatedButton.icon(
          onPressed: _handlePrimaryAction,
          icon: Icon(
            _status == AppointmentStatus.completada
                ? Icons.description_outlined
                : _status == AppointmentStatus.enCurso
                ? Icons.play_circle_outline
                : Icons.assignment_outlined,
          ),
          label: Text(nextActionLabel, style: GoogleFonts.poppins()),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo[600],
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          _AppointmentHero(caseData: widget.caseData, status: _status),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Flujo obligatorio',
            subtitle:
                'La preconsulta inicia la atención. El historial solo se habilita después de completar la cita.',
            child: Row(
              children: [
                Expanded(
                  child: _FlowStep(
                    title: 'Preconsulta',
                    active: _preConsultation != null,
                  ),
                ),
                Expanded(
                  child: _FlowStep(
                    title: 'Consulta',
                    active:
                        _status == AppointmentStatus.enCurso ||
                        _status == AppointmentStatus.completada,
                  ),
                ),
                Expanded(
                  child: _FlowStep(
                    title: 'Historial',
                    active: _medicalRecord != null,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (_preConsultation != null)
            _SectionCard(
              title: 'Preconsulta registrada',
              child: Column(
                children: [
                  _ReadonlyLine('Nombre', _preConsultation!.nombreCompleto),
                  _ReadonlyLine('Cédula', _preConsultation!.cedulaIdentidad),
                  _ReadonlyLine('Teléfono', _preConsultation!.telefono),
                  _ReadonlyLine(
                    'Fecha de nacimiento',
                    _preConsultation!.fechaNacimiento ?? 'No especificada',
                  ),
                  _ReadonlyLine(
                    'Motivo de consulta',
                    _preConsultation!.motivoConsulta,
                    isLast: true,
                  ),
                ],
              ),
            )
          else
            const _SectionCard(
              title: 'Preconsulta pendiente',
              child: Text(
                'Aquí solo se deben capturar datos básicos del paciente. No hay acceso al historial médico todavía.',
              ),
            ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Estado actual',
            child: Text(
              _status == AppointmentStatus.completada
                  ? 'La cita ya terminó. Ahora sí puedes crear o editar el historial clínico.'
                  : _status == AppointmentStatus.enCurso
                  ? 'Consulta en curso. Solo se muestran datos básicos y notas internas.'
                  : 'La cita aún no ha iniciado. Debes completar la preconsulta primero.',
              style: GoogleFonts.poppins(color: Colors.grey[700], height: 1.5),
            ),
          ),
          const SizedBox(height: 16),
          if (_internalNotes.isNotEmpty)
            _SectionCard(
              title: 'Notas internas rápidas',
              subtitle:
                  'Estas notas acompañan la consulta, pero no forman parte del historial final.',
              child: Text(
                _internalNotes,
                style: GoogleFonts.poppins(height: 1.5),
              ),
            ),
          if (_internalNotes.isNotEmpty) const SizedBox(height: 16),
          if (_medicalRecord != null)
            _MedicalRecordPreviewCard(record: _medicalRecord!)
          else
            _SectionCard(
              title: 'Historial médico',
              child: Row(
                children: [
                  Icon(
                    _status == AppointmentStatus.completada
                        ? Icons.lock_open_outlined
                        : Icons.lock_outline,
                    color: _status == AppointmentStatus.completada
                        ? Colors.green
                        : Colors.red[300],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _status == AppointmentStatus.completada
                          ? 'Ya puedes crear el historial con diagnóstico, tratamiento, medicamentos y referencia.'
                          : 'Bloqueado hasta que la cita pase a COMPLETADA.',
                      style: GoogleFonts.poppins(color: Colors.grey[700]),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _handlePrimaryAction() async {
    if (_status == AppointmentStatus.completada) {
      if (_preConsultation == null) return;
      final record = await Navigator.push<MedicalRecordDraft>(
        context,
        MaterialPageRoute(
          builder: (_) => CreateMedicalRecordPage(
            caseData: widget.caseData,
            preConsultation: _preConsultation!,
            initialRecord: _medicalRecord,
          ),
        ),
      );
      if (record != null) {
        setState(() => _medicalRecord = record);
      }
      return;
    }

    if (_status == AppointmentStatus.enCurso) {
      final notes = await Navigator.push<String>(
        context,
        MaterialPageRoute(
          builder: (_) => ConsultationPage(
            caseData: widget.caseData,
            preConsultation: _preConsultation!,
            initialNotes: _internalNotes,
          ),
        ),
      );
      if (notes != null) {
        setState(() {
          _internalNotes = notes;
          _status = AppointmentStatus.completada;
        });
      }
      return;
    }

    final preConsultation = await Navigator.push<PreConsultationData>(
      context,
      MaterialPageRoute(
        builder: (_) => PreConsultationPage(caseData: widget.caseData),
      ),
    );
    if (preConsultation != null) {
      setState(() {
        _preConsultation = preConsultation;
        _status = AppointmentStatus.enCurso;
      });
    }
  }
}

class PreConsultationPage extends StatefulWidget {
  const PreConsultationPage({super.key, required this.caseData});

  final AppointmentFlowCase caseData;

  @override
  State<PreConsultationPage> createState() => _PreConsultationPageState();
}

class _PreConsultationPageState extends State<PreConsultationPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _cedulaController;
  late final TextEditingController _phoneController;
  late final TextEditingController _birthController;
  late final TextEditingController _reasonController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.caseData.patientName);
    _cedulaController = TextEditingController(
      text: widget.caseData.patientCedula,
    );
    _phoneController = TextEditingController(
      text: widget.caseData.patientPhone,
    );
    _birthController = TextEditingController();
    _reasonController = TextEditingController(text: widget.caseData.reason);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _cedulaController.dispose();
    _phoneController.dispose();
    _birthController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _FormScaffold(
      title: 'Preconsulta',
      subtitle: 'Solo datos esenciales antes de entrar a consulta.',
      buttonLabel: 'Iniciar consulta',
      onSubmit: _submit,
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            _buildField(_nameController, 'Nombre completo'),
            _buildField(_cedulaController, 'Cédula de identidad'),
            _buildField(_phoneController, 'Teléfono'),
            _buildField(
              _birthController,
              'Fecha de nacimiento (opcional)',
              requiredField: false,
            ),
            _buildField(_reasonController, 'Motivo de consulta', maxLines: 3),
          ],
        ),
      ),
    );
  }

  Widget _buildField(
    TextEditingController controller,
    String label, {
    bool requiredField = true,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        ),
        validator: requiredField
            ? (value) => value == null || value.trim().isEmpty
                  ? 'Campo obligatorio'
                  : null
            : null,
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      PreConsultationData(
        nombreCompleto: _nameController.text.trim(),
        cedulaIdentidad: _cedulaController.text.trim(),
        telefono: _phoneController.text.trim(),
        fechaNacimiento: _birthController.text.trim().isEmpty
            ? null
            : _birthController.text.trim(),
        motivoConsulta: _reasonController.text.trim(),
      ),
    );
  }
}

class ConsultationPage extends StatefulWidget {
  const ConsultationPage({
    super.key,
    required this.caseData,
    required this.preConsultation,
    required this.initialNotes,
  });

  final AppointmentFlowCase caseData;
  final PreConsultationData preConsultation;
  final String initialNotes;

  @override
  State<ConsultationPage> createState() => _ConsultationPageState();
}

class _ConsultationPageState extends State<ConsultationPage> {
  late final TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    _notesController = TextEditingController(text: widget.initialNotes);
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _FormScaffold(
      title: 'Consulta en curso',
      subtitle: 'Durante la consulta solo ves datos básicos y notas rápidas.',
      buttonLabel: 'Finalizar consulta',
      onSubmit: () => Navigator.pop(context, _notesController.text.trim()),
      child: Column(
        children: [
          _SectionCard(
            title: 'Datos básicos disponibles',
            child: Column(
              children: [
                _ReadonlyLine(
                  'Paciente',
                  widget.preConsultation.nombreCompleto,
                ),
                _ReadonlyLine('Cédula', widget.preConsultation.cedulaIdentidad),
                _ReadonlyLine('Teléfono', widget.preConsultation.telefono),
                _ReadonlyLine(
                  'Motivo',
                  widget.preConsultation.motivoConsulta,
                  isLast: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const _SectionCard(
            title: 'Historial médico bloqueado',
            child: Text(
              'Todavía no se puede crear el historial clínico. Primero debes finalizar la consulta.',
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _notesController,
            maxLines: 6,
            decoration: InputDecoration(
              labelText: 'Notas internas rápidas',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CreateMedicalRecordPage extends StatefulWidget {
  const CreateMedicalRecordPage({
    super.key,
    required this.caseData,
    required this.preConsultation,
    this.initialRecord,
  });

  final AppointmentFlowCase caseData;
  final PreConsultationData preConsultation;
  final MedicalRecordDraft? initialRecord;

  @override
  State<CreateMedicalRecordPage> createState() =>
      _CreateMedicalRecordPageState();
}

class _CreateMedicalRecordPageState extends State<CreateMedicalRecordPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _diagnosticoController;
  late final TextEditingController _observacionesController;
  late final TextEditingController _tratamientoController;
  late final TextEditingController _recomendacionesController;
  late final TextEditingController _medicamentoController;
  late final TextEditingController _referenciaNotaController;
  late List<String> _medicamentos;
  late bool _referido;
  String? _especialidad;
  String? _doctorId;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialRecord;
    _diagnosticoController = TextEditingController(text: initial?.diagnostico);
    _observacionesController = TextEditingController(
      text: initial?.observaciones,
    );
    _tratamientoController = TextEditingController(text: initial?.tratamiento);
    _recomendacionesController = TextEditingController(
      text: initial?.recomendaciones,
    );
    _medicamentoController = TextEditingController();
    _referenciaNotaController = TextEditingController(
      text: initial?.referencia?.nota,
    );
    _medicamentos = List<String>.from(initial?.medicamentos ?? const []);
    _referido = initial?.referencia != null;
    _especialidad = initial?.referencia?.especialidad;
    _doctorId = initial?.referencia?.doctorId;
  }

  @override
  void dispose() {
    _diagnosticoController.dispose();
    _observacionesController.dispose();
    _tratamientoController.dispose();
    _recomendacionesController.dispose();
    _medicamentoController.dispose();
    _referenciaNotaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _FormScaffold(
      title: 'Historial médico',
      subtitle: 'Se crea solo después de marcar la cita como completada.',
      buttonLabel: 'Guardar historial médico',
      onSubmit: _submit,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionCard(
              title: 'Datos generales',
              subtitle: 'Resumen mínimo antes de registrar el historial.',
              child: Column(
                children: [
                  _ReadonlyLine(
                    'Paciente',
                    widget.preConsultation.nombreCompleto,
                  ),
                  _ReadonlyLine(
                    'Cédula',
                    widget.preConsultation.cedulaIdentidad,
                  ),
                  _ReadonlyLine(
                    'Motivo',
                    widget.preConsultation.motivoConsulta,
                  ),
                  _ReadonlyLine(
                    'Fecha',
                    widget.caseData.appointment.date,
                    isLast: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildTextArea(_diagnosticoController, 'Diagnóstico'),
            _buildTextArea(_observacionesController, 'Observaciones'),
            _buildTextArea(_tratamientoController, 'Tratamiento'),
            _buildMedicationBox(),
            const SizedBox(height: 16),
            _buildTextArea(_recomendacionesController, 'Recomendaciones'),
            const SizedBox(height: 16),
            SwitchListTile(
              value: _referido,
              onChanged: (value) => setState(() => _referido = value),
              title: Text(
                'Referir a otro médico o especialidad',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                'Opcional. Solo se completa si aplica una referencia.',
                style: GoogleFonts.poppins(fontSize: 12),
              ),
              contentPadding: EdgeInsets.zero,
            ),
            if (_referido) ...[
              DropdownButtonFormField<String>(
                initialValue: _especialidad,
                decoration: InputDecoration(
                  labelText: 'Especialidad',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                items: specialties
                    .map(
                      (item) =>
                          DropdownMenuItem(value: item, child: Text(item)),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _especialidad = value),
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: _doctorId,
                decoration: InputDecoration(
                  labelText: 'Médico sugerido (opcional)',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                items: mockDoctors
                    .map(
                      (doctor) => DropdownMenuItem(
                        value: doctor.id,
                        child: Text(doctor.name),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _doctorId = value),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _referenciaNotaController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'Nota de referencia',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTextArea(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        maxLines: 4,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        ),
        validator: (value) =>
            value == null || value.trim().isEmpty ? 'Campo obligatorio' : null,
      ),
    );
  }

  Widget _buildMedicationBox() {
    return _SectionCard(
      title: 'Medicamentos',
      subtitle: 'Lista opcional del tratamiento indicado.',
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _medicamentoController,
                  decoration: InputDecoration(
                    labelText: 'Agregar medicamento',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              FilledButton(
                onPressed: () {
                  final value = _medicamentoController.text.trim();
                  if (value.isEmpty) return;
                  setState(() => _medicamentos.add(value));
                  _medicamentoController.clear();
                },
                child: const Text('Añadir'),
              ),
            ],
          ),
          if (_medicamentos.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _medicamentos
                  .map(
                    (item) => Chip(
                      label: Text(item),
                      onDeleted: () {
                        setState(() => _medicamentos.remove(item));
                      },
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      MedicalRecordDraft(
        diagnostico: _diagnosticoController.text.trim(),
        observaciones: _observacionesController.text.trim(),
        tratamiento: _tratamientoController.text.trim(),
        medicamentos: _medicamentos,
        recomendaciones: _recomendacionesController.text.trim(),
        referencia: _referido
            ? MedicalReferenceData(
                especialidad: _especialidad,
                doctorId: _doctorId,
                nota: _referenciaNotaController.text.trim(),
              )
            : null,
      ),
    );
  }
}

class _AppointmentHero extends StatelessWidget {
  const _AppointmentHero({required this.caseData, required this.status});

  final AppointmentFlowCase caseData;
  final AppointmentStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.indigo[700]!, Colors.indigo[500]!],
        ),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(caseData.patientPhotoUrl!),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  caseData.patientName,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${caseData.reason} · ${caseData.appointment.time}',
                  style: GoogleFonts.poppins(color: Colors.white70),
                ),
                const SizedBox(height: 10),
                _StatusChip(status: status),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child, this.subtitle});

  final String title;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: GoogleFonts.poppins(color: Colors.grey[600]),
            ),
          ],
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _FlowStep extends StatelessWidget {
  const _FlowStep({required this.title, required this.active});

  final String title;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: active ? Colors.indigo : Colors.grey[300],
          child: Icon(
            active ? Icons.check : Icons.circle_outlined,
            color: Colors.white,
            size: 16,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: active ? Colors.indigo : Colors.grey[500],
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _ReadonlyLine extends StatelessWidget {
  const _ReadonlyLine(this.label, this.value, {this.isLast = false});

  final String label;
  final String value;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: GoogleFonts.poppins(color: Colors.grey[500], fontSize: 12),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class _MedicalRecordPreviewCard extends StatelessWidget {
  const _MedicalRecordPreviewCard({required this.record});

  final MedicalRecordDraft record;

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: 'Historial médico guardado',
      subtitle:
          'Documento post-cita separado de la preconsulta, con lo esencial del acto médico.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ReadonlyLine('Diagnóstico', record.diagnostico),
          _ReadonlyLine('Tratamiento', record.tratamiento),
          _ReadonlyLine('Recomendaciones', record.recomendaciones),
          if (record.medicamentos.isNotEmpty) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: record.medicamentos
                  .map((item) => Chip(label: Text(item)))
                  .toList(),
            ),
          ],
          if (record.referencia != null) ...[
            const SizedBox(height: 12),
            Text(
              'Referencia médica',
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              '${record.referencia!.especialidad ?? 'Especialidad por definir'}'
              '${record.referencia!.nota == null || record.referencia!.nota!.isEmpty ? '' : ' · ${record.referencia!.nota}'}',
              style: GoogleFonts.poppins(color: Colors.grey[700]),
            ),
          ],
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final AppointmentStatus status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      AppointmentStatus.pendiente => Colors.orange,
      AppointmentStatus.confirmada => Colors.blue,
      AppointmentStatus.enCurso => Colors.indigo,
      AppointmentStatus.completada => Colors.green,
      _ => Colors.grey,
    };

    final label = switch (status) {
      AppointmentStatus.pendiente => 'PENDIENTE',
      AppointmentStatus.confirmada => 'CONFIRMADA',
      AppointmentStatus.enCurso => 'EN CURSO',
      AppointmentStatus.completada => 'COMPLETADA',
      AppointmentStatus.cancelada => 'CANCELADA',
      AppointmentStatus.noShow => 'NO SHOW',
      AppointmentStatus.rechazada => 'RECHAZADA',
      AppointmentStatus.reprogramada => 'REPROGRAMADA',
      AppointmentStatus.enEspera => 'EN ESPERA',
      AppointmentStatus.expirada => 'EXPIRADA',
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _FormScaffold extends StatelessWidget {
  const _FormScaffold({
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.onSubmit,
    required this.child,
  });

  final String title;
  final String subtitle;
  final String buttonLabel;
  final VoidCallback onSubmit;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: onSubmit,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo[600],
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          child: Text(buttonLabel, style: GoogleFonts.poppins()),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(subtitle, style: GoogleFonts.poppins(color: Colors.grey[600])),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }
}
