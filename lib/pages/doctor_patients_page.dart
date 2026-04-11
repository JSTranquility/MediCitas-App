import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/experience_demo_data.dart';
import 'shared_design_pages.dart';

class DoctorPatientsPage extends StatefulWidget {
  const DoctorPatientsPage({super.key});

  @override
  State<DoctorPatientsPage> createState() => _DoctorPatientsPageState();
}

class _DoctorPatientsPageState extends State<DoctorPatientsPage> {
  String _selectedFilter = 'Todos';

  @override
  Widget build(BuildContext context) {
    final visiblePatients = demoDoctorPatients.where((patient) {
      if (_selectedFilter == 'Todos') {
        return true;
      }
      return patient.riskLabel == _selectedFilter;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Pacientes',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const DoctorScheduleCalendarPage(),
                ),
              );
            },
            icon: const Icon(Icons.calendar_month_outlined),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SecretaryDashboardPage(),
                ),
              );
            },
            icon: const Icon(Icons.support_agent_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo[700]!, Colors.indigo[500]!],
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Panel de pacientes',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Acceso rapido a timeline, historiales, referencias y recetas.',
                  style: GoogleFonts.poppins(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: const [
                    Expanded(
                      child: _DoctorStatCard(
                        label: 'Activos',
                        value: '24',
                        icon: Icons.groups_2_outlined,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: _DoctorStatCard(
                        label: 'Referidos',
                        value: '5',
                        icon: Icons.compare_arrows_outlined,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          TextField(
            decoration: InputDecoration(
              hintText: 'Buscar paciente, cedula o telefono...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: ['Todos', 'Monitoreo', 'Seguimiento', 'Estable']
                .map(
                  (label) => ChoiceChip(
                    label: Text(label),
                    selected: _selectedFilter == label,
                    onSelected: (_) {
                      setState(() => _selectedFilter = label);
                    },
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 18),
          ...visiblePatients.map(
            (patient) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _PatientCard(
                patient: patient,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PatientDetailPage(patient: patient),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PatientDetailPage extends StatelessWidget {
  const PatientDetailPage({super.key, required this.patient});

  final DemoPatientProfile patient;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          patient.name,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo[700]!, Colors.indigo[500]!],
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundImage: NetworkImage(patient.avatarUrl),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        patient.name,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${patient.ageLabel} · ${patient.insurance}',
                        style: GoogleFonts.poppins(color: Colors.white70),
                      ),
                      const SizedBox(height: 10),
                      _DoctorStatusPill(
                        label: patient.riskLabel,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _DoctorSectionCard(
            title: 'Resumen clinico',
            child: Column(
              children: [
                _DoctorInfoRow('Telefono', patient.phone),
                _DoctorInfoRow('Ubicacion', patient.location),
                _DoctorInfoRow('Ultima visita', patient.lastVisitLabel),
                _DoctorInfoRow('Proxima visita', patient.nextVisitLabel),
                _DoctorInfoRow('Condiciones', patient.conditions.join(', ')),
                _DoctorInfoRow('Resumen', patient.summary, isLast: true),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _DoctorSectionCard(
            title: 'Acciones clinicas',
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _PanelActionTile(
                  icon: Icons.timeline_outlined,
                  label: 'Timeline',
                  color: Colors.indigo,
                  onTap: () =>
                      _push(context, PatientTimelinePage(patient: patient)),
                ),
                _PanelActionTile(
                  icon: Icons.description_outlined,
                  label: 'Historiales',
                  color: Colors.blueGrey,
                  onTap: () =>
                      _push(context, MedicalRecordListPage(patient: patient)),
                ),
                _PanelActionTile(
                  icon: Icons.biotech_outlined,
                  label: 'Resultados',
                  color: Colors.teal,
                  onTap: () => _push(
                    context,
                    LabResultsPage(
                      title: 'Resultados de ${patient.name}',
                      results: patient.labResults,
                    ),
                  ),
                ),
                _PanelActionTile(
                  icon: Icons.medication_outlined,
                  label: 'Nueva receta',
                  color: Colors.green,
                  onTap: () =>
                      _push(context, CreatePrescriptionPage(patient: patient)),
                ),
                _PanelActionTile(
                  icon: Icons.compare_arrows_outlined,
                  label: 'Referencia',
                  color: Colors.orange,
                  onTap: () =>
                      _push(context, CreateReferralPage(patient: patient)),
                ),
                _PanelActionTile(
                  icon: Icons.chat_bubble_outline,
                  label: 'Mensajes',
                  color: Colors.blue,
                  onTap: () => _push(context, const MessagesPage()),
                ),
                _PanelActionTile(
                  icon: Icons.folder_copy_outlined,
                  label: 'Documentos',
                  color: Colors.deepPurple,
                  onTap: () => _push(
                    context,
                    DocumentCenterPage(
                      title: 'Documentos de ${patient.name}',
                      documents: patient.documents,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _push(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }
}

class PatientTimelinePage extends StatelessWidget {
  const PatientTimelinePage({super.key, required this.patient});

  final DemoPatientProfile patient;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Timeline de paciente',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: patient.timeline
            .map(
              (event) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.indigo.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.fiber_manual_record,
                          color: Colors.indigo,
                          size: 14,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              event.title,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${event.dateLabel} · ${event.categoryLabel}',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              event.description,
                              style: GoogleFonts.poppins(height: 1.45),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class MedicalRecordListPage extends StatelessWidget {
  const MedicalRecordListPage({super.key, required this.patient});

  final DemoPatientProfile patient;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Historiales previos',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: patient.records
            .map(
              (record) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(22),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MedicalRecordDetailPage(
                            record: record,
                            patientName: patient.name,
                          ),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.indigo.withValues(
                              alpha: 0.12,
                            ),
                            child: const Icon(
                              Icons.description_outlined,
                              color: Colors.indigo,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  record.title,
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  '${record.dateLabel} · ${record.doctorName}',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  record.summary,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right_rounded),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class CreatePrescriptionPage extends StatefulWidget {
  const CreatePrescriptionPage({super.key, required this.patient});

  final DemoPatientProfile patient;

  @override
  State<CreatePrescriptionPage> createState() => _CreatePrescriptionPageState();
}

class _CreatePrescriptionPageState extends State<CreatePrescriptionPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _doseController = TextEditingController();
  final TextEditingController _frequencyController = TextEditingController();
  final TextEditingController _durationController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  final List<String> _draftItems = [];

  @override
  void dispose() {
    _nameController.dispose();
    _doseController.dispose();
    _frequencyController.dispose();
    _durationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Nueva receta',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Guardar receta demo', style: GoogleFonts.poppins()),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _nameController,
            decoration: _inputDecoration('Medicamento'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _doseController,
            decoration: _inputDecoration('Dosis'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _frequencyController,
            decoration: _inputDecoration('Frecuencia'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _durationController,
            decoration: _inputDecoration('Duracion'),
          ),
          const SizedBox(height: 12),
          FilledButton.tonal(
            onPressed: _addDraftItem,
            child: Text('Agregar linea', style: GoogleFonts.poppins()),
          ),
          const SizedBox(height: 16),
          ..._draftItems.map(
            (item) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(item, style: GoogleFonts.poppins()),
            ),
          ),
          TextField(
            controller: _notesController,
            maxLines: 5,
            decoration: _inputDecoration(
              'Indicaciones para ${widget.patient.name}',
            ),
          ),
        ],
      ),
    );
  }

  void _addDraftItem() {
    final name = _nameController.text.trim();
    final dose = _doseController.text.trim();
    final frequency = _frequencyController.text.trim();
    final duration = _durationController.text.trim();
    if ([name, dose, frequency, duration].any((item) => item.isEmpty)) {
      return;
    }
    setState(() {
      _draftItems.add('$name · $dose · $frequency · $duration');
    });
    _nameController.clear();
    _doseController.clear();
    _frequencyController.clear();
    _durationController.clear();
  }
}

class CreateReferralPage extends StatefulWidget {
  const CreateReferralPage({super.key, required this.patient});

  final DemoPatientProfile patient;

  @override
  State<CreateReferralPage> createState() => _CreateReferralPageState();
}

class _CreateReferralPageState extends State<CreateReferralPage> {
  String _specialty = 'Nutricion';
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const specialties = [
      'Nutricion',
      'Neumologia',
      'Endocrinologia',
      'Cardiologia',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Crear referencia',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Guardar referencia demo', style: GoogleFonts.poppins()),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          DropdownButtonFormField<String>(
            initialValue: _specialty,
            items: specialties
                .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                .toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => _specialty = value);
              }
            },
            decoration: _inputDecoration('Especialidad'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _notesController,
            maxLines: 6,
            decoration: _inputDecoration(
              'Nota clinica para ${widget.patient.name}',
            ),
          ),
        ],
      ),
    );
  }
}

class DoctorScheduleCalendarPage extends StatelessWidget {
  const DoctorScheduleCalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Agenda visual',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo[700]!, Colors.indigo[500]!],
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Disponibilidad del medico',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Configuracion visual de horarios, cupos, buffers y dias libres.',
                  style: GoogleFonts.poppins(
                    color: Colors.white.withValues(alpha: 0.9),
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: const [
                    Expanded(
                      child: _ScheduleConfigStat(
                        label: 'Duracion',
                        value: '30 min',
                        icon: Icons.timer_outlined,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: _ScheduleConfigStat(
                        label: 'Cupos activos',
                        value: '18',
                        icon: Icons.event_available_outlined,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const _DoctorSectionCard(
            title: 'Reglas de disponibilidad',
            child: Column(
              children: [
                _AvailabilityRuleTile(
                  title: 'Lunes a viernes',
                  description: '08:00 AM - 12:00 PM y 02:00 PM - 05:00 PM',
                  status: 'Activo',
                  color: Colors.green,
                ),
                SizedBox(height: 12),
                _AvailabilityRuleTile(
                  title: 'Sabados',
                  description: '09:00 AM - 01:00 PM, solo seguimiento',
                  status: 'Limitado',
                  color: Colors.orange,
                ),
                SizedBox(height: 12),
                _AvailabilityRuleTile(
                  title: 'Domingos y feriados',
                  description: 'Agenda cerrada automaticamente',
                  status: 'Bloqueado',
                  color: Colors.red,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const _DoctorSectionCard(
            title: 'Configuracion de cupos',
            child: Column(
              children: [
                _ScheduleSettingRow(
                  label: 'Duracion por consulta',
                  value: '30 minutos',
                ),
                _ScheduleSettingRow(
                  label: 'Buffer entre citas',
                  value: '10 minutos',
                ),
                _ScheduleSettingRow(
                  label: 'Cupos por bloque',
                  value: '2 pacientes',
                ),
                _ScheduleSettingRow(
                  label: 'Modalidades',
                  value: 'Presencial y virtual',
                  isLast: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const _DoctorSectionCard(
            title: 'Dias libres y excepciones',
            child: Column(
              children: [
                _BlockedDayTile(
                  dateLabel: '17 Apr 2026',
                  reason: 'Congreso medico',
                ),
                SizedBox(height: 12),
                _BlockedDayTile(
                  dateLabel: '21 Apr 2026',
                  reason: 'Cierre de consultorio por mantenimiento',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...demoDoctorSchedule
            .map(
              (day) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _DoctorSectionCard(
                  title: day.dateLabel,
                  child: Column(
                    children: day.entries
                        .map(
                          (entry) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 80,
                                  child: Text(
                                    entry.timeLabel,
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.indigo[700],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                      color: Colors.grey[50],
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          entry.patientName,
                                          style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Text(
                                          '${entry.reason} · ${entry.room}',
                                          style: GoogleFonts.poppins(
                                            fontSize: 12,
                                            color: Colors.grey[600],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                _DoctorStatusPill(
                                  label: entry.statusLabel,
                                  color: Colors.indigo,
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ScheduleConfigStat extends StatelessWidget {
  const _ScheduleConfigStat({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(height: 10),
          Text(
            value,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(label, style: GoogleFonts.poppins(color: Colors.white70)),
        ],
      ),
    );
  }
}

class _AvailabilityRuleTile extends StatelessWidget {
  const _AvailabilityRuleTile({
    required this.title,
    required this.description,
    required this.status,
    required this.color,
  });

  final String title;
  final String description;
  final String status;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.14)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.12),
            child: Icon(Icons.calendar_month_outlined, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          _DoctorStatusPill(label: status, color: color),
        ],
      ),
    );
  }
}

class _ScheduleSettingRow extends StatelessWidget {
  const _ScheduleSettingRow({
    required this.label,
    required this.value,
    this.isLast = false,
  });

  final String label;
  final String value;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.indigo.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.tune_outlined,
              color: Colors.indigo,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.poppins(color: Colors.grey[600]),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            value,
            textAlign: TextAlign.right,
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _BlockedDayTile extends StatelessWidget {
  const _BlockedDayTile({required this.dateLabel, required this.reason});

  final String dateLabel;
  final String reason;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.event_busy_outlined, color: Colors.red),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dateLabel,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  reason,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),
          const _DoctorStatusPill(label: 'Bloqueado', color: Colors.red),
        ],
      ),
    );
  }
}

class _PatientCard extends StatelessWidget {
  const _PatientCard({required this.patient, required this.onTap});

  final DemoPatientProfile patient;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage(patient.avatarUrl),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      patient.name,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '${patient.ageLabel} · ${patient.lastVisitLabel}',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      patient.summary,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              _DoctorStatusPill(label: patient.riskLabel, color: Colors.indigo),
            ],
          ),
        ),
      ),
    );
  }
}

class _PanelActionTile extends StatelessWidget {
  const _PanelActionTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 145,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 10),
              Text(
                label,
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DoctorSectionCard extends StatelessWidget {
  const _DoctorSectionCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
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
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _DoctorInfoRow extends StatelessWidget {
  const _DoctorInfoRow(this.label, this.value, {this.isLast = false});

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
            width: 110,
            child: Text(
              label,
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[500]),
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

class _DoctorStatCard extends StatelessWidget {
  const _DoctorStatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(height: 10),
          Text(
            value,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(label, style: GoogleFonts.poppins(color: Colors.white70)),
        ],
      ),
    );
  }
}

class _DoctorStatusPill extends StatelessWidget {
  const _DoctorStatusPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

InputDecoration _inputDecoration(String label) {
  return InputDecoration(
    labelText: label,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
  );
}
