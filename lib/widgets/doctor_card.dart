import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/doctor.dart';

class DoctorCard extends StatelessWidget {
  final Doctor doctor;

  const DoctorCard({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          // Navigate to doctor profile
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Ver perfil de ${doctor.name}')),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isCompact = constraints.maxWidth < 360;

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: isCompact
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildDoctorPhoto(),
                            const SizedBox(width: 12),
                            Expanded(child: _buildDoctorInfo()),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(child: _buildMedicalCenter()),
                            const SizedBox(width: 12),
                            _buildReserveButton(context),
                          ],
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildDoctorPhoto(),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildDoctorInfo(),
                              const SizedBox(height: 8),
                              _buildMedicalCenter(),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        _buildReserveButton(context),
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDoctorPhoto() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: CachedNetworkImage(
        imageUrl: doctor.photo,
        width: 80,
        height: 80,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          width: 80,
          height: 80,
          color: Colors.grey[200],
          child: const Center(child: CircularProgressIndicator()),
        ),
        errorWidget: (context, url, error) => Container(
          width: 80,
          height: 80,
          color: Colors.grey[200],
          child: Icon(Icons.person, size: 40, color: Colors.grey[400]),
        ),
      ),
    );
  }

  Widget _buildDoctorInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          doctor.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          doctor.specialty,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: Colors.blue[600],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          doctor.experience,
          style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Icon(Icons.location_on, size: 14, color: Colors.grey[500]),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                doctor.location,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            ...List.generate(5, (index) {
              return Icon(
                index < doctor.rating.floor()
                    ? Icons.star
                    : index < doctor.rating
                    ? Icons.star_half
                    : Icons.star_border,
                size: 16,
                color: Colors.amber,
              );
            }),
            const SizedBox(width: 8),
            Text(
              doctor.rating.toStringAsFixed(1),
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMedicalCenter() {
    return Text(
      doctor.medicalCenter,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey[500]),
    );
  }

  Widget _buildReserveButton(BuildContext context) {
    return SizedBox(
      width: 104,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DoctorAvailabilityBookingPage(doctor: doctor),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue[600],
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          'Reservar',
          style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}

class DoctorAvailabilityBookingPage extends StatefulWidget {
  const DoctorAvailabilityBookingPage({super.key, required this.doctor});

  final Doctor doctor;

  @override
  State<DoctorAvailabilityBookingPage> createState() =>
      _DoctorAvailabilityBookingPageState();
}

class _DoctorAvailabilityBookingPageState
    extends State<DoctorAvailabilityBookingPage> {
  String _selectedDate = '15 Apr';
  String _selectedTime = '10:00';
  String _selectedType = 'Presencial';

  @override
  Widget build(BuildContext context) {
    final doctor = widget.doctor;
    final availableSlots = doctor.availableHours.take(5).toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Reservar cita',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: ElevatedButton.icon(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Reserva demo: ${doctor.name} - $_selectedDate, $_selectedTime',
                ),
              ),
            );
          },
          icon: const Icon(Icons.check_circle_outline),
          label: Text('Confirmar reserva demo', style: GoogleFonts.poppins()),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue[600],
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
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
              borderRadius: BorderRadius.circular(26),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: CachedNetworkImage(
                    imageUrl: doctor.photo,
                    width: 68,
                    height: 68,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doctor.name,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${doctor.specialty} - ${doctor.medicalCenter}',
                        style: GoogleFonts.poppins(
                          color: Colors.white.withValues(alpha: 0.86),
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _BookingPill(
                        label: '${availableSlots.length} cupos visibles',
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(
                child: _BookingMetric(
                  label: 'Duracion',
                  value: '30 min',
                  icon: Icons.timer_outlined,
                  color: Colors.blue,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _BookingMetric(
                  label: 'Modalidades',
                  value: '2',
                  icon: Icons.video_call_outlined,
                  color: Colors.indigo,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _BookingSection(
            title: 'Fecha disponible',
            subtitle:
                'Solo se muestran dias con cupos activos en esta maqueta.',
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: ['15 Apr', '16 Apr', '18 Apr', '22 Apr']
                  .map(
                    (date) => ChoiceChip(
                      label: Text(date),
                      selected: _selectedDate == date,
                      onSelected: (_) => setState(() => _selectedDate = date),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 16),
          _BookingSection(
            title: 'Hora disponible',
            subtitle:
                'Los espacios ocupados y buffers quedan bloqueados visualmente.',
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ...availableSlots.map(
                  (time) => _TimeSlotChip(
                    label: time,
                    available: time != '11:00',
                    selected: _selectedTime == time,
                    onTap: () {
                      if (time == '11:00') return;
                      setState(() => _selectedTime = time);
                    },
                  ),
                ),
                _TimeSlotChip(
                  label: '13:30',
                  available: false,
                  selected: false,
                  note: 'Buffer',
                  onTap: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _BookingSection(
            title: 'Modalidad',
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: ['Presencial', 'Virtual']
                  .map(
                    (type) => ChoiceChip(
                      label: Text(type),
                      selected: _selectedType == type,
                      onSelected: (_) => setState(() => _selectedType = type),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 16),
          _BookingSection(
            title: 'Resumen de disponibilidad',
            child: Column(
              children: [
                _BookingInfoLine('Consultorio', 'Consultorio 2'),
                _BookingInfoLine('Seguro', doctor.acceptedInsurance.first),
                _BookingInfoLine('Cupo seleccionado', _selectedTime),
                _BookingInfoLine('Modalidad', _selectedType, isLast: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BookingSection extends StatelessWidget {
  const _BookingSection({
    required this.title,
    required this.child,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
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
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
            ),
          ],
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _BookingMetric extends StatelessWidget {
  const _BookingMetric({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 10),
          Text(
            value,
            style: GoogleFonts.poppins(
              color: color,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}

class _TimeSlotChip extends StatelessWidget {
  const _TimeSlotChip({
    required this.label,
    required this.available,
    required this.selected,
    required this.onTap,
    this.note,
  });

  final String label;
  final bool available;
  final bool selected;
  final VoidCallback onTap;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final color = available ? Colors.blue : Colors.grey;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 92,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: selected
              ? Colors.blue.withValues(alpha: 0.14)
              : color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? Colors.blue : color.withValues(alpha: 0.18),
          ),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: GoogleFonts.poppins(
                color: selected ? Colors.blue[700] : color,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              available ? 'Libre' : (note ?? 'Ocupado'),
              style: GoogleFonts.poppins(
                fontSize: 10,
                color: selected ? Colors.blue[700] : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BookingInfoLine extends StatelessWidget {
  const _BookingInfoLine(this.label, this.value, {this.isLast = false});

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
            width: 104,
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

class _BookingPill extends StatelessWidget {
  const _BookingPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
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
