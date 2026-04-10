import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/experience_demo_data.dart';
import '../services/auth_service.dart';
import 'shared_design_pages.dart';

class AppointmentsPage extends StatefulWidget {
  const AppointmentsPage({super.key});

  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}

class _AppointmentsPageState extends State<AppointmentsPage> {
  String _selectedFilter = 'Todas';

  @override
  Widget build(BuildContext context) {
    final userName = AuthService().currentUser?.name ?? 'Paciente demo';
    final upcomingCount = demoPatientAppointments
        .where((item) => item.statusLabel != 'Completada')
        .length;
    final completedCount = demoPatientAppointments
        .where((item) => item.statusLabel == 'Completada')
        .length;
    final visibleAppointments = demoPatientAppointments.where((item) {
      switch (_selectedFilter) {
        case 'Activas':
          return item.statusLabel != 'Completada';
        case 'Completadas':
          return item.statusLabel == 'Completada';
        default:
          return true;
      }
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue[700]!, Colors.blue[500]!],
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mis citas',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Agenda, seguimiento y documentos de $userName.',
                      style: GoogleFonts.poppins(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: _HeaderStatCard(
                            label: 'Activas',
                            value: '$upcomingCount',
                            icon: Icons.calendar_month_outlined,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _HeaderStatCard(
                            label: 'Completadas',
                            value: '$completedCount',
                            icon: Icons.check_circle_outline,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Atajos',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _ShortcutChip(
                        icon: Icons.biotech_outlined,
                        label: 'Resultados',
                        color: Colors.teal,
                        onTap: () => _openPage(context, const LabResultsPage()),
                      ),
                      _ShortcutChip(
                        icon: Icons.folder_copy_outlined,
                        label: 'Documentos',
                        color: Colors.deepPurple,
                        onTap: () =>
                            _openPage(context, const DocumentCenterPage()),
                      ),
                      _ShortcutChip(
                        icon: Icons.credit_card_outlined,
                        label: 'Pagos',
                        color: Colors.orange,
                        onTap: () => _openPage(context, const PaymentsPage()),
                      ),
                      _ShortcutChip(
                        icon: Icons.chat_bubble_outline,
                        label: 'Mensajes',
                        color: Colors.blue,
                        onTap: () => _openPage(context, const MessagesPage()),
                      ),
                      _ShortcutChip(
                        icon: Icons.task_alt_outlined,
                        label: 'Completar perfil',
                        color: Colors.indigo,
                        onTap: () => _openPage(
                          context,
                          CompleteProfilePage(
                            userName: userName,
                            isDoctor: false,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: ['Todas', 'Activas', 'Completadas']
                        .map(
                          (label) => Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: ChoiceChip(
                              label: Text(label),
                              selected: _selectedFilter == label,
                              onSelected: (_) {
                                setState(() => _selectedFilter = label);
                              },
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 30),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final appointment = visibleAppointments[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: _AppointmentCard(
                    appointment: appointment,
                    onTap: () {
                      _openPage(
                        context,
                        PatientAppointmentDetailPage(appointment: appointment),
                      );
                    },
                  ),
                );
              }, childCount: visibleAppointments.length),
            ),
          ),
        ],
      ),
    );
  }

  void _openPage(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }
}

class PatientAppointmentDetailPage extends StatefulWidget {
  const PatientAppointmentDetailPage({super.key, required this.appointment});

  final DemoAppointmentCardData appointment;

  @override
  State<PatientAppointmentDetailPage> createState() =>
      _PatientAppointmentDetailPageState();
}

class _PatientAppointmentDetailPageState
    extends State<PatientAppointmentDetailPage> {
  late String _dateLabel;
  late String _timeLabel;
  late String _statusLabel;

  @override
  void initState() {
    super.initState();
    _dateLabel = widget.appointment.dateLabel;
    _timeLabel = widget.appointment.timeLabel;
    _statusLabel = widget.appointment.statusLabel;
  }

  bool get _isCompleted => _statusLabel == 'Completada';

  @override
  Widget build(BuildContext context) {
    final appointment = widget.appointment;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Detalle de cita',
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
                colors: [Colors.blue[700]!, Colors.blue[500]!],
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(appointment.doctorPhotoUrl),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        appointment.doctorName,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        appointment.specialty,
                        style: GoogleFonts.poppins(color: Colors.white70),
                      ),
                      const SizedBox(height: 10),
                      _StatusTag(
                        label: _statusLabel,
                        color: _statusColor(_statusLabel),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _InfoCard(
            title: 'Resumen',
            rows: [
              _DetailRowData('Fecha', _dateLabel),
              _DetailRowData('Hora', _timeLabel),
              _DetailRowData('Centro', appointment.medicalCenter),
              _DetailRowData('Ubicacion', appointment.location),
              _DetailRowData('Seguro', appointment.insurance),
              _DetailRowData('Modalidad', appointment.typeLabel),
              _DetailRowData('Motivo', appointment.reason),
              _DetailRowData('Costo', appointment.feeLabel, isLast: true),
            ],
          ),
          const SizedBox(height: 16),
          _ActionPanel(
            title: 'Acciones',
            actions: [
              if (!_isCompleted)
                _ActionTileData(
                  icon: Icons.edit_calendar_outlined,
                  label: 'Reagendar',
                  color: Colors.blue,
                  onTap: _openReschedule,
                ),
              if (!_isCompleted)
                _ActionTileData(
                  icon: Icons.event_busy_outlined,
                  label: 'Cancelar',
                  color: Colors.red,
                  onTap: _openCancel,
                ),
              _ActionTileData(
                icon: Icons.chat_bubble_outline,
                label: 'Mensajes',
                color: Colors.indigo,
                onTap: () => _push(const MessagesPage()),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _ActionPanel(
            title: 'Documentos clinicos',
            actions: [
              if (appointment.record != null)
                _ActionTileData(
                  icon: Icons.description_outlined,
                  label: 'Historial',
                  color: Colors.indigo,
                  onTap: () => _push(
                    MedicalRecordDetailPage(
                      record: appointment.record!,
                      patientName: 'Juan Perez',
                    ),
                  ),
                ),
              if (appointment.prescription != null)
                _ActionTileData(
                  icon: Icons.medication_outlined,
                  label: 'Receta',
                  color: Colors.green,
                  onTap: () => _push(
                    PrescriptionDetailPage(
                      prescription: appointment.prescription!,
                    ),
                  ),
                ),
              if (appointment.referral != null)
                _ActionTileData(
                  icon: Icons.compare_arrows_outlined,
                  label: 'Referencia',
                  color: Colors.orange,
                  onTap: () => _push(
                    ReferralDetailPage(referral: appointment.referral!),
                  ),
                ),
              _ActionTileData(
                icon: Icons.biotech_outlined,
                label: 'Resultados',
                color: Colors.teal,
                onTap: () =>
                    _push(LabResultsPage(results: appointment.labResults)),
              ),
              _ActionTileData(
                icon: Icons.folder_copy_outlined,
                label: 'Documentos',
                color: Colors.deepPurple,
                onTap: () =>
                    _push(DocumentCenterPage(documents: appointment.documents)),
              ),
              _ActionTileData(
                icon: Icons.payments_outlined,
                label: 'Pagos',
                color: Colors.blueGrey,
                onTap: () =>
                    _push(PaymentsPage(payments: appointment.payments)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _openReschedule() async {
    final result = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(
        builder: (_) => RescheduleAppointmentPage(
          initialDateLabel: _dateLabel,
          initialTimeLabel: _timeLabel,
        ),
      ),
    );

    if (result == null) {
      return;
    }

    setState(() {
      _dateLabel = result['date'] ?? _dateLabel;
      _timeLabel = result['time'] ?? _timeLabel;
      _statusLabel = 'Reagendada';
    });
  }

  Future<void> _openCancel() async {
    final cancelled = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const CancelAppointmentPage()),
    );

    if (cancelled == true) {
      setState(() => _statusLabel = 'Cancelada');
    }
  }

  void _push(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }
}

class RescheduleAppointmentPage extends StatefulWidget {
  const RescheduleAppointmentPage({
    super.key,
    required this.initialDateLabel,
    required this.initialTimeLabel,
  });

  final String initialDateLabel;
  final String initialTimeLabel;

  @override
  State<RescheduleAppointmentPage> createState() =>
      _RescheduleAppointmentPageState();
}

class _RescheduleAppointmentPageState extends State<RescheduleAppointmentPage> {
  late String _selectedDate;
  late String _selectedTime;
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDateLabel;
    _selectedTime = widget.initialTimeLabel;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const dates = ['16 Apr 2026', '17 Apr 2026', '18 Apr 2026'];
    const times = ['09:00 AM', '10:30 AM', '02:00 PM', '04:00 PM'];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Reagendar cita',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context, {
              'date': _selectedDate,
              'time': _selectedTime,
            });
          },
          child: Text('Guardar nuevo horario', style: GoogleFonts.poppins()),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Nueva fecha',
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: dates
                .map(
                  (date) => ChoiceChip(
                    label: Text(date),
                    selected: _selectedDate == date,
                    onSelected: (_) => setState(() => _selectedDate = date),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 20),
          Text(
            'Hora disponible',
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: times
                .map(
                  (time) => ChoiceChip(
                    label: Text(time),
                    selected: _selectedTime == time,
                    onSelected: (_) => setState(() => _selectedTime = time),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _controller,
            maxLines: 4,
            decoration: InputDecoration(
              labelText: 'Motivo del cambio',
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

class CancelAppointmentPage extends StatefulWidget {
  const CancelAppointmentPage({super.key});

  @override
  State<CancelAppointmentPage> createState() => _CancelAppointmentPageState();
}

class _CancelAppointmentPageState extends State<CancelAppointmentPage> {
  String _reason = 'Cambio de horario';
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const reasons = [
      'Cambio de horario',
      'Ya no necesito la cita',
      'Emergencia personal',
      'Duplicada',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Cancelar cita',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red[600]),
          child: Text('Confirmar cancelacion', style: GoogleFonts.poppins()),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Selecciona un motivo',
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...reasons.map(
            (reason) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                onTap: () => setState(() => _reason = reason),
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: _reason == reason
                        ? Colors.red.withValues(alpha: 0.08)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: _reason == reason
                          ? Colors.red
                          : Colors.grey.shade300,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _reason == reason
                            ? Icons.check_circle
                            : Icons.radio_button_unchecked,
                        color: _reason == reason
                            ? Colors.red
                            : Colors.grey[500],
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(reason, style: GoogleFonts.poppins()),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _controller,
            maxLines: 4,
            decoration: InputDecoration(
              labelText: 'Notas adicionales',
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

class _AppointmentCard extends StatelessWidget {
  const _AppointmentCard({required this.appointment, required this.onTap});

  final DemoAppointmentCardData appointment;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage(appointment.doctorPhotoUrl),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appointment.doctorName,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '${appointment.specialty} · ${appointment.dateLabel}',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${appointment.timeLabel} · ${appointment.medicalCenter}',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _StatusTag(
                    label: appointment.statusLabel,
                    color: _statusColor(appointment.statusLabel),
                  ),
                  const SizedBox(height: 8),
                  Icon(Icons.chevron_right_rounded, color: Colors.grey[400]),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionPanel extends StatelessWidget {
  const _ActionPanel({required this.title, required this.actions});

  final String title;
  final List<_ActionTileData> actions;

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
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: actions
                .map(
                  (action) => SizedBox(
                    width: 140,
                    child: InkWell(
                      onTap: action.onTap,
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: action.color.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(action.icon, color: action.color),
                            const SizedBox(height: 10),
                            Text(
                              action.label,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.title, required this.rows});

  final String title;
  final List<_DetailRowData> rows;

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
          ...rows.map(
            (row) => Padding(
              padding: EdgeInsets.only(bottom: row.isLast ? 0 : 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 90,
                    child: Text(
                      row.label,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[500],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      row.value,
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderStatCard extends StatelessWidget {
  const _HeaderStatCard({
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
      padding: const EdgeInsets.all(16),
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

class _ShortcutChip extends StatelessWidget {
  const _ShortcutChip({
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
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.poppins(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusTag extends StatelessWidget {
  const _StatusTag({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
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

class _ActionTileData {
  const _ActionTileData({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
}

class _DetailRowData {
  const _DetailRowData(this.label, this.value, {this.isLast = false});

  final String label;
  final String value;
  final bool isLast;
}

Color _statusColor(String label) {
  switch (label) {
    case 'Confirmada':
      return Colors.blue;
    case 'Pendiente':
      return Colors.orange;
    case 'Reagendada':
      return Colors.deepPurple;
    case 'Cancelada':
      return Colors.red;
    case 'Completada':
      return Colors.green;
    default:
      return Colors.blueGrey;
  }
}
