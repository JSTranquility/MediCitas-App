import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/experience_demo_data.dart';

class CompleteProfilePage extends StatelessWidget {
  const CompleteProfilePage({
    super.key,
    required this.userName,
    required this.isDoctor,
    this.checklist,
  });

  final String userName;
  final bool isDoctor;
  final List<DemoChecklistItem>? checklist;

  @override
  Widget build(BuildContext context) {
    final accent = isDoctor ? Colors.indigo : Colors.blue;
    final items = checklist ?? (isDoctor ? doctorChecklist : patientChecklist);
    final completed = items.where((item) => item.completed).length;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Completar perfil',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _HeroCard(
            accent: accent,
            icon: isDoctor ? Icons.workspace_premium : Icons.verified_user,
            title: isDoctor ? 'Onboarding profesional' : 'Perfil del paciente',
            subtitle:
                '$userName lleva $completed de ${items.length} pasos completados.',
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Checklist principal',
            subtitle:
                'Todo lo necesario para dejar la experiencia lista a nivel visual.',
            child: Column(
              children: items
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _ChecklistTile(item: item, accent: accent),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Proximo paso sugerido',
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: accent.withValues(alpha: 0.12),
                  child: Icon(Icons.flag_outlined, color: accent),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    isDoctor
                        ? 'Subir documentos profesionales y configurar cobros acelera la activacion completa.'
                        : 'Confirmar alergias, documentos y datos de emergencia mejora preconsulta y seguimiento.',
                    style: GoogleFonts.poppins(height: 1.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key, this.title = 'Mensajes', this.conversations});

  final String title;
  final List<DemoConversation>? conversations;

  @override
  Widget build(BuildContext context) {
    final items = conversations ?? demoConversations;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          title,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _SectionCard(
            title: 'Bandeja activa',
            subtitle:
                'Canal demo para paciente, medico, secretaria y seguimiento rapido.',
            child: Column(
              children: items
                  .map(
                    (conversation) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Material(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(18),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ConversationPage(
                                  conversation: conversation,
                                ),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 24,
                                  backgroundImage: NetworkImage(
                                    conversation.avatarUrl,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        conversation.name,
                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(
                                        conversation.roleLabel,
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          color: Colors.blueGrey[600],
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        conversation.lastMessage,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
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
                                    Text(
                                      conversation.timeLabel,
                                      style: GoogleFonts.poppins(
                                        fontSize: 11,
                                        color: Colors.grey[500],
                                      ),
                                    ),
                                    if (conversation.unreadCount > 0) ...[
                                      const SizedBox(height: 8),
                                      Container(
                                        width: 22,
                                        height: 22,
                                        decoration: BoxDecoration(
                                          color: Colors.blue[600],
                                          shape: BoxShape.circle,
                                        ),
                                        alignment: Alignment.center,
                                        child: Text(
                                          '${conversation.unreadCount}',
                                          style: GoogleFonts.poppins(
                                            color: Colors.white,
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class ConversationPage extends StatefulWidget {
  const ConversationPage({super.key, required this.conversation});

  final DemoConversation conversation;

  @override
  State<ConversationPage> createState() => _ConversationPageState();
}

class _ConversationPageState extends State<ConversationPage> {
  late List<DemoChatMessage> _messages;
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _messages = List<DemoChatMessage>.from(widget.conversation.messages);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.conversation.name,
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
            ),
            Text(
              widget.conversation.roleLabel,
              style: GoogleFonts.poppins(fontSize: 12),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    hintText: 'Escribe un mensaje...',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              FloatingActionButton.small(
                onPressed: _sendMessage,
                backgroundColor: Colors.blue[600],
                child: const Icon(Icons.send),
              ),
            ],
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _messages.length,
        itemBuilder: (context, index) {
          final message = _messages[index];
          return Align(
            alignment: message.fromMe
                ? Alignment.centerRight
                : Alignment.centerLeft,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 290),
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: message.fromMe ? Colors.blue[600] : Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.text,
                    style: GoogleFonts.poppins(
                      color: message.fromMe ? Colors.white : Colors.grey[900],
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    message.timeLabel,
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: message.fromMe ? Colors.white70 : Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      return;
    }

    setState(() {
      _messages = [
        ..._messages,
        DemoChatMessage(text: text, fromMe: true, timeLabel: 'Ahora'),
      ];
    });
    _controller.clear();
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({
    required this.accent,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final Color accent;
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            accent.withValues(alpha: 0.95),
            accent.withValues(alpha: 0.75),
          ],
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 14),
          Text(
            title,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: GoogleFonts.poppins(
              color: Colors.white.withValues(alpha: 0.92),
              height: 1.45,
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
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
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

class _ChecklistTile extends StatelessWidget {
  const _ChecklistTile({required this.item, required this.accent});

  final DemoChecklistItem item;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: item.completed
                ? accent.withValues(alpha: 0.12)
                : Colors.grey[200],
            child: Icon(
              item.completed ? Icons.check : Icons.radio_button_unchecked,
              size: 16,
              color: item.completed ? accent : Colors.grey[500],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  item.description,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PaymentsPage extends StatelessWidget {
  const PaymentsPage({
    super.key,
    this.title = 'Pagos',
    this.subtitle,
    this.payments,
    this.doctorMode = false,
  });

  final String title;
  final String? subtitle;
  final List<DemoPayment>? payments;
  final bool doctorMode;

  @override
  Widget build(BuildContext context) {
    final items =
        payments ??
        demoPatientAppointments.expand((item) => item.payments).toList();
    final paid = items.where((item) => item.statusLabel == 'Pagado').length;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          title,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _HeroCard(
            accent: doctorMode ? Colors.green : Colors.blue,
            icon: doctorMode ? Icons.account_balance_wallet : Icons.credit_card,
            title: doctorMode ? 'Centro de cobros' : 'Centro de pagos',
            subtitle:
                subtitle ??
                (doctorMode
                    ? 'Resumen visual de ingresos, liquidaciones y facturas.'
                    : 'Copagos, facturas y reembolsos de las citas del paciente.'),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _MetricCard(
                  label: doctorMode ? 'Cobros cerrados' : 'Pagos aplicados',
                  value: '$paid',
                  accent: Colors.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _MetricCard(
                  label: doctorMode ? 'Pendientes' : 'Por pagar',
                  value: '${items.length - paid}',
                  accent: Colors.orange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Movimientos',
            child: Column(
              children: items
                  .map(
                    (payment) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: _paymentColor(
                                payment.statusLabel,
                              ).withValues(alpha: 0.12),
                              child: Icon(
                                payment.statusLabel == 'Pagado'
                                    ? Icons.check_circle_outline
                                    : Icons.schedule,
                                color: _paymentColor(payment.statusLabel),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    payment.title,
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    '${payment.dateLabel} · ${payment.methodLabel}',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  payment.amountLabel,
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                _StatusPill(
                                  label: payment.statusLabel,
                                  color: _paymentColor(payment.statusLabel),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class LabResultsPage extends StatelessWidget {
  const LabResultsPage({
    super.key,
    this.title = 'Resultados',
    this.subtitle,
    this.results,
  });

  final String title;
  final String? subtitle;
  final List<DemoLabResult>? results;

  @override
  Widget build(BuildContext context) {
    final items =
        results ??
        demoPatientAppointments.expand((item) => item.labResults).toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          title,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _HeroCard(
            accent: Colors.teal,
            icon: Icons.biotech_outlined,
            title: 'Laboratorios y estudios',
            subtitle:
                subtitle ??
                'Resultados clave con valores destacados y comentario general.',
          ),
          const SizedBox(height: 16),
          ...items.map(
            (result) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _SectionCard(
                title: result.title,
                subtitle:
                    '${result.dateLabel} · ${result.source} · ${result.statusLabel}',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      result.summary,
                      style: GoogleFonts.poppins(height: 1.45),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: result.metrics
                          .map(
                            (metric) => Container(
                              width: 140,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.grey[50],
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    metric.label,
                                    style: GoogleFonts.poppins(
                                      fontSize: 11,
                                      color: Colors.grey[500],
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    metric.value,
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    metric.hint,
                                    style: GoogleFonts.poppins(
                                      fontSize: 11,
                                      color: Colors.teal[700],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DocumentCenterPage extends StatelessWidget {
  const DocumentCenterPage({
    super.key,
    this.title = 'Documentos',
    this.documents,
  });

  final String title;
  final List<DemoDocument>? documents;

  @override
  Widget build(BuildContext context) {
    final items =
        documents ??
        demoPatientAppointments.expand((item) => item.documents).toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          title,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _HeroCard(
            accent: Colors.deepPurple,
            icon: Icons.folder_copy_outlined,
            title: 'Centro documental',
            subtitle:
                'Facturas, coberturas, archivos clinicos y comprobantes relacionados a citas.',
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Archivos recientes',
            child: Column(
              children: items
                  .map(
                    (document) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.deepPurple.withValues(
                                alpha: 0.12,
                              ),
                              child: const Icon(
                                Icons.insert_drive_file_outlined,
                                color: Colors.deepPurple,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    document.title,
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    '${document.typeLabel} · ${document.dateLabel}',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    document.description,
                                    style: GoogleFonts.poppins(fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            _StatusPill(
                              label: document.statusLabel,
                              color: Colors.deepPurple,
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class MedicalRecordDetailPage extends StatelessWidget {
  const MedicalRecordDetailPage({
    super.key,
    required this.record,
    this.patientName = 'Paciente demo',
  });

  final DemoMedicalRecord record;
  final String patientName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Historial medico',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _HeroCard(
            accent: Colors.indigo,
            icon: Icons.description_outlined,
            title: record.title,
            subtitle:
                '$patientName · ${record.dateLabel} · ${record.doctorName}',
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Diagnostico',
            child: Text(
              record.diagnosis,
              style: GoogleFonts.poppins(height: 1.5),
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Observaciones',
            child: Text(
              record.observations,
              style: GoogleFonts.poppins(height: 1.5),
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Tratamiento y seguimiento',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(record.treatment, style: GoogleFonts.poppins(height: 1.5)),
                const SizedBox(height: 10),
                Text(
                  'Seguimiento: ${record.followUp}',
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Medicamentos',
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: record.medications
                  .map((item) => Chip(label: Text(item)))
                  .toList(),
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Recomendaciones',
            child: Text(
              record.recommendations,
              style: GoogleFonts.poppins(height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class PrescriptionDetailPage extends StatelessWidget {
  const PrescriptionDetailPage({super.key, required this.prescription});

  final DemoPrescription prescription;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Receta',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _HeroCard(
            accent: Colors.green,
            icon: Icons.medication_outlined,
            title: 'Indicacion medica',
            subtitle: '${prescription.doctorName} · ${prescription.dateLabel}',
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Medicamentos',
            child: Column(
              children: prescription.items
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.name,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${item.dose} · ${item.frequency} · ${item.duration}',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Indicaciones',
            child: Text(
              prescription.instructions,
              style: GoogleFonts.poppins(height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class ReferralDetailPage extends StatelessWidget {
  const ReferralDetailPage({super.key, required this.referral});

  final DemoReferral referral;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Referencia medica',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _HeroCard(
            accent: Colors.orange,
            icon: Icons.compare_arrows_outlined,
            title: referral.specialty,
            subtitle:
                '${referral.doctorName} · ${referral.dateLabel} · ${referral.statusLabel}',
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Motivo',
            child: Text(
              referral.reason,
              style: GoogleFonts.poppins(height: 1.5),
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Nota de referencia',
            child: Text(referral.note, style: GoogleFonts.poppins(height: 1.5)),
          ),
        ],
      ),
    );
  }
}

class SecretaryDashboardPage extends StatelessWidget {
  const SecretaryDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final queue = demoDoctorSchedule.first.entries;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Secretaria',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _HeroCard(
            accent: Colors.blueGrey,
            icon: Icons.support_agent_outlined,
            title: 'Recepcion y check-in',
            subtitle:
                'Panel visual para confirmar llegadas, revisar pagos y abrir preconsulta.',
          ),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(
                child: _MetricCard(
                  label: 'Llegadas hoy',
                  value: '9',
                  accent: Colors.blueGrey,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _MetricCard(
                  label: 'Pagos por validar',
                  value: '3',
                  accent: Colors.orange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Fila actual',
            child: Column(
              children: queue
                  .map(
                    (entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.blueGrey.withValues(
                                alpha: 0.12,
                              ),
                              child: const Icon(
                                Icons.person_outline,
                                color: Colors.blueGrey,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    entry.patientName,
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    '${entry.timeLabel} · ${entry.room}',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            _StatusPill(
                              label: entry.statusLabel,
                              color: Colors.blueGrey,
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.accent,
  });

  final String label;
  final String value;
  final Color accent;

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
          Text(
            label,
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: accent,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.label, required this.color});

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
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

Color _paymentColor(String label) {
  switch (label) {
    case 'Pagado':
      return Colors.green;
    case 'Pendiente':
      return Colors.orange;
    default:
      return Colors.blueGrey;
  }
}
