import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/experience_demo_data.dart';
import '../data/mock_data.dart';
import '../models/doctor.dart';
import '../services/auth_service.dart';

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
          _PaymentSimulationPanel(doctorMode: doctorMode),
          const SizedBox(height: 16),
          const _PaymentReceiptPreview(),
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

class _PaymentSimulationPanel extends StatelessWidget {
  const _PaymentSimulationPanel({required this.doctorMode});

  final bool doctorMode;

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: doctorMode ? 'Liquidacion simulada' : 'Factura simulada',
      subtitle: doctorMode
          ? 'Ingresos, retenciones y estado de liquidacion del medico.'
          : 'Cobertura ARS, copago, metodo de pago y autorizacion.',
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                _PaymentBreakdownRow(
                  label: doctorMode ? 'Honorarios brutos' : 'Consulta',
                  value: 'RD\$ 2,500',
                ),
                const _PaymentBreakdownRow(
                  label: 'Cobertura ARS Humano',
                  value: '-RD\$ 2,000',
                  color: Colors.green,
                ),
                _PaymentBreakdownRow(
                  label: doctorMode ? 'Comision plataforma' : 'Copago',
                  value: doctorMode ? '-RD\$ 250' : 'RD\$ 500',
                  color: Colors.orange,
                ),
                _PaymentBreakdownRow(
                  label: doctorMode ? 'Neto a liquidar' : 'Total paciente',
                  value: doctorMode ? 'RD\$ 2,250' : 'RD\$ 500',
                  color: Colors.blue,
                  isLast: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              _StatusPill(label: 'Tarjeta Visa', color: Colors.blueGrey),
              _StatusPill(label: 'AUT-HUM-88421', color: Colors.indigo),
              _StatusPill(label: 'Copago aplicado', color: Colors.orange),
              _StatusPill(label: 'Recibo listo', color: Colors.green),
            ],
          ),
        ],
      ),
    );
  }
}

class _PaymentBreakdownRow extends StatelessWidget {
  const _PaymentBreakdownRow({
    required this.label,
    required this.value,
    this.color,
    this.isLast = false,
  });

  final String label;
  final String value;
  final Color? color;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? Colors.grey[800]!;

    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
            ),
          ),
          Text(
            value,
            style: GoogleFonts.poppins(
              color: effectiveColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentReceiptPreview extends StatelessWidget {
  const _PaymentReceiptPreview();

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: 'Recibo y comprobante',
      subtitle: 'Preview demo para paciente, caja y auditoria.',
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.green.withValues(alpha: 0.18)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _DocumentQrPreview(color: Colors.green),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'RC-2026-0410-018',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Metodo: Tarjeta Visa\nAutorizacion: AUT-HUM-88421\nCopago: RD\$ 500',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      height: 1.55,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 10),
                  const _StatusPill(
                    label: 'Codigo VER-PAY-88421',
                    color: Colors.green,
                  ),
                ],
              ),
            ),
          ],
        ),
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
          _ExportDocumentPreview(
            accent: Colors.green,
            typeLabel: 'RECETA MEDICA',
            documentCode: 'RX-2026-00091',
            doctorName: prescription.doctorName,
            patientName: 'Juan Perez',
            dateLabel: prescription.dateLabel,
            verificationCode: 'VER-RX-88421',
            signatureLabel: 'Firma digital del medico',
            detailRows: const [
              _ExportDetailRow(label: 'Centro', value: 'MediCitas RD'),
              _ExportDetailRow(label: 'ARS', value: 'ARS Humano'),
              _ExportDetailRow(label: 'Estado', value: 'Lista para PDF'),
            ],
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
          _ExportDocumentPreview(
            accent: Colors.orange,
            typeLabel: 'REFERIMIENTO MEDICO',
            documentCode: 'REF-2026-00034',
            doctorName: referral.doctorName,
            patientName: 'Juan Perez',
            dateLabel: referral.dateLabel,
            verificationCode: 'VER-REF-22910',
            signatureLabel: 'Firma digital de origen',
            detailRows: [
              const _ExportDetailRow(label: 'Destino', value: 'MediCitas RD'),
              _ExportDetailRow(
                label: 'Especialidad',
                value: referral.specialty,
              ),
              _ExportDetailRow(label: 'Estado', value: referral.statusLabel),
            ],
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

class _ExportDocumentPreview extends StatelessWidget {
  const _ExportDocumentPreview({
    required this.accent,
    required this.typeLabel,
    required this.documentCode,
    required this.doctorName,
    required this.patientName,
    required this.dateLabel,
    required this.verificationCode,
    required this.signatureLabel,
    required this.detailRows,
  });

  final Color accent;
  final String typeLabel;
  final String documentCode;
  final String doctorName;
  final String patientName;
  final String dateLabel;
  final String verificationCode;
  final String signatureLabel;
  final List<_ExportDetailRow> detailRows;

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: 'PDF exportable',
      subtitle: 'Documento demo con logo, firma y codigo verificable.',
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: accent.withValues(alpha: 0.18)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(Icons.local_hospital_outlined, color: accent),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'MediCitas RD',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        typeLabel,
                        style: GoogleFonts.poppins(
                          color: accent,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                _StatusPill(label: documentCode, color: accent),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  _ExportDetailLine(label: 'Paciente', value: patientName),
                  _ExportDetailLine(label: 'Medico', value: doctorName),
                  _ExportDetailLine(label: 'Fecha', value: dateLabel),
                  ...detailRows.map(
                    (row) =>
                        _ExportDetailLine(label: row.label, value: row.value),
                  ),
                  const _ExportDetailLine(
                    label: 'Formato',
                    value: 'PDF con comprobante',
                    isLast: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _DocumentQrPreview(color: accent),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        verificationCode,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          color: accent,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        signatureLabel,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        height: 36,
                        width: 150,
                        alignment: Alignment.bottomCenter,
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: accent.withValues(alpha: 0.6),
                              width: 2,
                            ),
                          ),
                        ),
                        child: Text(
                          doctorName.split(' ').take(2).join(' '),
                          style: GoogleFonts.poppins(
                            color: accent,
                            fontSize: 12,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _DocumentActionChip(
                  icon: Icons.picture_as_pdf_outlined,
                  label: 'Generar PDF',
                  color: accent,
                ),
                _DocumentActionChip(
                  icon: Icons.ios_share_outlined,
                  label: 'Enviar',
                  color: Colors.blueGrey,
                ),
                _DocumentActionChip(
                  icon: Icons.print_outlined,
                  label: 'Imprimir',
                  color: Colors.indigo,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ExportDetailRow {
  const _ExportDetailRow({required this.label, required this.value});

  final String label;
  final String value;
}

class _ExportDetailLine extends StatelessWidget {
  const _ExportDetailLine({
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
      padding: EdgeInsets.only(bottom: isLast ? 0 : 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 88,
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

class _DocumentActionChip extends StatelessWidget {
  const _DocumentActionChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.poppins(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _DocumentQrPreview extends StatelessWidget {
  const _DocumentQrPreview({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    const filledIndexes = {
      0,
      1,
      2,
      4,
      6,
      7,
      8,
      10,
      12,
      14,
      16,
      17,
      20,
      22,
      24,
      25,
      27,
      29,
      30,
      32,
      35,
      36,
      38,
      40,
      42,
      44,
      45,
      48,
    };

    return Container(
      width: 82,
      height: 82,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.18)),
      ),
      child: Wrap(
        spacing: 3,
        runSpacing: 3,
        children: List.generate(49, (index) {
          final filled = filledIndexes.contains(index);
          return Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: filled ? color : Colors.grey[200],
              borderRadius: BorderRadius.circular(2),
            ),
          );
        }),
      ),
    );
  }
}

class SecretaryDashboardPage extends StatelessWidget {
  const SecretaryDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final queue = demoDoctorSchedule.first.entries;
    final assignedDoctor = _assignedSecretaryDoctor();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Recepcion',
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
                'Agenda de ${assignedDoctor.name}, confirmacion de llegadas, cobros y comunicacion interna.',
          ),
          const SizedBox(height: 16),
          _SecretaryAssignedDoctorCard(doctorName: assignedDoctor.name),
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
            title: 'Accesos de secretaria',
            subtitle: 'Atajos diarios para operar el consultorio asignado.',
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _SecretaryActionTile(
                  icon: Icons.chat_bubble_outline,
                  label: 'Chat medico',
                  color: Colors.indigo,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ConversationPage(conversation: secretaryDoctorChat),
                    ),
                  ),
                ),
                _SecretaryActionTile(
                  icon: Icons.point_of_sale_outlined,
                  label: 'Cobros',
                  color: Colors.orange,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SecretaryPaymentsPage(),
                    ),
                  ),
                ),
                _SecretaryActionTile(
                  icon: Icons.calendar_month_outlined,
                  label: 'Agenda',
                  color: Colors.blueGrey,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SecretaryDoctorWorkspacePage(),
                    ),
                  ),
                ),
                _SecretaryActionTile(
                  icon: Icons.mark_chat_read_outlined,
                  label: 'Pacientes',
                  color: Colors.blue,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SecretaryMessagesPage(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Fila actual',
            child: Column(
              children: queue
                  .map(
                    (entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Material(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(18),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  SecretaryAppointmentManagementPage(
                                    patientName: entry.patientName,
                                    timeLabel: entry.timeLabel,
                                    reason: entry.reason,
                                    room: entry.room,
                                    statusLabel: entry.statusLabel,
                                  ),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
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
                                        '${entry.timeLabel} · ${entry.room}',
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Toca para editar cita y check-in',
                                        style: GoogleFonts.poppins(
                                          fontSize: 11,
                                          color: Colors.blueGrey[500],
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
                                const Icon(
                                  Icons.chevron_right_rounded,
                                  color: Colors.grey,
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

class SecretaryAppointmentManagementPage extends StatefulWidget {
  const SecretaryAppointmentManagementPage({
    super.key,
    required this.patientName,
    required this.timeLabel,
    required this.reason,
    required this.room,
    required this.statusLabel,
  });

  final String patientName;
  final String timeLabel;
  final String reason;
  final String room;
  final String statusLabel;

  @override
  State<SecretaryAppointmentManagementPage> createState() =>
      _SecretaryAppointmentManagementPageState();
}

class _SecretaryAppointmentManagementPageState
    extends State<SecretaryAppointmentManagementPage> {
  late String _dateLabel;
  late String _timeLabel;
  late String _statusLabel;
  late String _insuranceLabel;
  late String _paymentMethod;
  late bool _checkedIn;
  late final TextEditingController _phoneController;
  late final TextEditingController _cedulaController;
  late final TextEditingController _copayController;
  late final TextEditingController _reasonController;
  late final TextEditingController _notesController;
  late final TextEditingController _preConsultationController;

  @override
  void initState() {
    super.initState();
    _dateLabel = 'Hoy';
    _timeLabel = widget.timeLabel;
    _statusLabel = widget.statusLabel;
    _insuranceLabel = 'ARS Humano';
    _paymentMethod = 'Tarjeta Visa';
    _checkedIn = widget.statusLabel == 'En curso';
    _phoneController = TextEditingController(text: '809-555-0001');
    _cedulaController = TextEditingController(text: '001-1234567-8');
    _copayController = TextEditingController(text: 'RD\$ 500');
    _reasonController = TextEditingController(text: widget.reason);
    _notesController = TextEditingController(
      text: 'Paciente debe confirmar documento y cobertura antes de consulta.',
    );
    _preConsultationController = TextEditingController(
      text: 'Presion pendiente. Alergias por confirmar en recepcion.',
    );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _cedulaController.dispose();
    _copayController.dispose();
    _reasonController.dispose();
    _notesController.dispose();
    _preConsultationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const dates = ['Hoy', 'Manana', '17 Apr', '18 Apr'];
    const times = ['09:00 AM', '10:00 AM', '11:30 AM', '02:00 PM', '03:30 PM'];
    const statuses = [
      'Pendiente',
      'Confirmada',
      'Llegada',
      'En curso',
      'Reagendada',
      'Cancelada',
    ];
    const insurances = [
      'ARS Humano',
      'ARS Palic',
      'ARS Universal',
      'ARS Futuro',
      'Sin seguro',
    ];
    const paymentMethods = [
      'Tarjeta Visa',
      'Efectivo',
      'Transferencia',
      'Pago pendiente',
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Gestion de cita',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: ElevatedButton.icon(
          onPressed: _saveDemo,
          icon: const Icon(Icons.save_outlined),
          label: Text('Guardar cambios demo', style: GoogleFonts.poppins()),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueGrey[800],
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
          _HeroCard(
            accent: Colors.blueGrey,
            icon: Icons.edit_calendar_outlined,
            title: widget.patientName,
            subtitle:
                'Cita de ${widget.room} - $_dateLabel, $_timeLabel - $_statusLabel',
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Cita',
            subtitle: 'Fecha, hora y estado operativo.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SecretaryFieldLabel('Fecha'),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: dates
                      .map(
                        (date) => ChoiceChip(
                          label: Text(date),
                          selected: _dateLabel == date,
                          onSelected: (_) => setState(() => _dateLabel = date),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: _timeLabel,
                  decoration: _secretaryInputDecoration('Hora'),
                  items: times
                      .map(
                        (time) =>
                            DropdownMenuItem(value: time, child: Text(time)),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _timeLabel = value);
                    }
                  },
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: statuses.contains(_statusLabel)
                      ? _statusLabel
                      : 'Pendiente',
                  decoration: _secretaryInputDecoration('Estado de la cita'),
                  items: statuses
                      .map(
                        (status) => DropdownMenuItem(
                          value: status,
                          child: Text(status),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _statusLabel = value;
                        _checkedIn = value == 'Llegada' || value == 'En curso';
                      });
                    }
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Paciente y administrativo',
            subtitle: 'Datos que recepcion puede corregir antes de consulta.',
            child: Column(
              children: [
                _SecretaryReadonlyBox(
                  label: 'Paciente',
                  value: widget.patientName,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: _secretaryInputDecoration('Telefono/contacto'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _cedulaController,
                  decoration: _secretaryInputDecoration('Cedula/documento'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _insuranceLabel,
                  decoration: _secretaryInputDecoration('Seguro/ARS'),
                  items: insurances
                      .map(
                        (insurance) => DropdownMenuItem(
                          value: insurance,
                          child: Text(insurance),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _insuranceLabel = value);
                    }
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Pago y copago',
            subtitle: 'Datos de cobro visibles para caja y medico.',
            child: Column(
              children: [
                DropdownButtonFormField<String>(
                  initialValue: _paymentMethod,
                  decoration: _secretaryInputDecoration('Metodo de pago'),
                  items: paymentMethods
                      .map(
                        (method) => DropdownMenuItem(
                          value: method,
                          child: Text(method),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _paymentMethod = value);
                    }
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _copayController,
                  decoration: _secretaryInputDecoration('Copago'),
                ),
                const SizedBox(height: 12),
                const _SecretaryReadonlyBox(
                  label: 'Autorizacion ARS',
                  value: 'AUT-HUM-88421',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Check-in y recepcion',
            subtitle: 'La secretaria registra llegada y notas operativas.',
            child: Column(
              children: [
                SwitchListTile(
                  value: _checkedIn,
                  onChanged: (value) {
                    setState(() {
                      _checkedIn = value;
                      if (value && _statusLabel == 'Pendiente') {
                        _statusLabel = 'Llegada';
                      }
                    });
                  },
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    'Paciente hizo check-in',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    _checkedIn
                        ? 'Listo para preconsulta basica'
                        : 'Pendiente de llegada',
                    style: GoogleFonts.poppins(fontSize: 12),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _notesController,
                  maxLines: 4,
                  decoration: _secretaryInputDecoration('Notas de recepcion'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Preconsulta basica',
            subtitle: 'Solo datos previos permitidos por la clinica.',
            child: Column(
              children: [
                TextField(
                  controller: _reasonController,
                  maxLines: 3,
                  decoration: _secretaryInputDecoration(
                    'Motivo basico de consulta',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _preConsultationController,
                  maxLines: 5,
                  decoration: _secretaryInputDecoration(
                    'Notas de preconsulta basica',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  void _saveDemo() {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        const SnackBar(
          content: Text('Cambios demo guardados en esta pantalla'),
        ),
      );
  }
}
/*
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
*/

class SecretaryDoctorWorkspacePage extends StatelessWidget {
  const SecretaryDoctorWorkspacePage({super.key});

  @override
  Widget build(BuildContext context) {
    final assignedDoctor = _assignedSecretaryDoctor();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Medico asignado',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _HeroCard(
            accent: Colors.indigo,
            icon: Icons.medical_services_outlined,
            title: assignedDoctor.name,
            subtitle:
                '${assignedDoctor.specialty} - ${assignedDoctor.medicalCenter}',
          ),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(
                child: _MetricCard(
                  label: 'Citas hoy',
                  value: '12',
                  accent: Colors.indigo,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _MetricCard(
                  label: 'Pendientes',
                  value: '4',
                  accent: Colors.orange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Perfil operativo',
            subtitle:
                'Acceso limitado al perfil del medico para operar el consultorio.',
            child: _SecretaryCommunicationTile(
              icon: Icons.badge_outlined,
              title: 'Abrir perfil del medico',
              subtitle:
                  'Datos profesionales, agenda, cobros y permisos visibles.',
              color: Colors.indigo,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      SecretaryDoctorProfilePage(doctor: assignedDoctor),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Relacion secretaria-medico',
            subtitle: 'Asignacion visual usada para filtrar agenda y cobros.',
            child: Column(
              children: [
                const _SecretaryInfoLine(
                  label: 'Secretaria',
                  value: 'Laura Gonzalez',
                ),
                _SecretaryInfoLine(label: 'Medico', value: assignedDoctor.name),
                _SecretaryInfoLine(
                  label: 'Consultorio',
                  value: assignedDoctor.medicalCenter,
                ),
                const _SecretaryInfoLine(
                  label: 'Permisos',
                  value: 'Agenda, check-in, mensajes y cobros',
                  isLast: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Contacto con el medico',
            subtitle: 'Canal interno para cambios de agenda y casos urgentes.',
            child: Column(
              children: [
                _SecretaryCommunicationTile(
                  icon: Icons.chat_bubble_outline,
                  title: 'Chat directo',
                  subtitle: 'Conversacion interna con ${assignedDoctor.name}.',
                  color: Colors.indigo,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ConversationPage(conversation: secretaryDoctorChat),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                _SecretaryCommunicationTile(
                  icon: Icons.notification_important_outlined,
                  title: 'Aviso urgente',
                  subtitle: 'Paciente en recepcion requiere validacion.',
                  color: Colors.red,
                  onTap: () => _showSecretaryDemoMessage(context),
                ),
                const SizedBox(height: 12),
                _SecretaryCommunicationTile(
                  icon: Icons.event_repeat_outlined,
                  title: 'Solicitar cambio de agenda',
                  subtitle: 'Enviar propuesta de cambio al medico.',
                  color: Colors.orange,
                  onTap: () => _showSecretaryDemoMessage(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Agenda del consultorio',
            child: Column(
              children: demoDoctorSchedule.first.entries
                  .map(
                    (entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _SecretaryScheduleTile(
                        time: entry.timeLabel,
                        patient: entry.patientName,
                        reason: entry.reason,
                        room: entry.room,
                        status: entry.statusLabel,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SecretaryAppointmentManagementPage(
                              patientName: entry.patientName,
                              timeLabel: entry.timeLabel,
                              reason: entry.reason,
                              room: entry.room,
                              statusLabel: entry.statusLabel,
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

class SecretaryDoctorProfilePage extends StatelessWidget {
  const SecretaryDoctorProfilePage({super.key, required this.doctor});

  final Doctor doctor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Perfil del medico',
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
                  radius: 36,
                  backgroundImage: NetworkImage(doctor.photo),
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
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${doctor.specialty} - ${doctor.experience}',
                        style: GoogleFonts.poppins(color: Colors.white70),
                      ),
                      const SizedBox(height: 10),
                      const _StatusPill(
                        label: 'Medico asignado',
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Datos profesionales',
            subtitle: 'Informacion necesaria para recepcion y soporte.',
            child: Column(
              children: [
                _SecretaryInfoLine(
                  label: 'Centro',
                  value: doctor.medicalCenter,
                ),
                _SecretaryInfoLine(label: 'Ubicacion', value: doctor.location),
                _SecretaryInfoLine(
                  label: 'Especialidad',
                  value: doctor.specialty,
                ),
                _SecretaryInfoLine(label: 'Rating', value: '${doctor.rating}'),
                _SecretaryInfoLine(
                  label: 'Seguros',
                  value: doctor.acceptedInsurance.join(', '),
                  isLast: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Bio publica',
            child: Text(
              doctor.bio ?? 'Perfil profesional disponible para pacientes.',
              style: GoogleFonts.poppins(height: 1.5),
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Acciones permitidas',
            subtitle: 'Lo que la secretaria puede hacer desde este perfil.',
            child: Column(
              children: [
                _SecretaryPermissionTile(
                  title: 'Gestionar agenda',
                  detail: 'Confirmar, reagendar y revisar cupos del medico.',
                  color: Colors.indigo,
                ),
                const SizedBox(height: 12),
                _SecretaryPermissionTile(
                  title: 'Contactar al medico',
                  detail: 'Chat interno y avisos urgentes del consultorio.',
                  color: Colors.blue,
                ),
                const SizedBox(height: 12),
                _SecretaryPermissionTile(
                  title: 'Validar cobros',
                  detail: 'Copagos y recibos asociados a las citas del medico.',
                  color: Colors.orange,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Limites de acceso',
            subtitle:
                'El perfil operativo no abre informacion clinica privada.',
            child: Column(
              children: const [
                _SecretaryRestrictedTile(
                  title: 'No edita historial medico',
                  detail: 'Solo el medico puede crear o modificar historial.',
                ),
                SizedBox(height: 12),
                _SecretaryRestrictedTile(
                  title: 'No aprueba medicos',
                  detail: 'Esa accion sigue siendo de administracion.',
                ),
                SizedBox(height: 12),
                _SecretaryRestrictedTile(
                  title: 'No ve reportes globales',
                  detail: 'Solo ve datos operativos del consultorio asignado.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Horario visible',
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: doctor.availableHours
                  .take(6)
                  .map((hour) => _StatusPill(label: hour, color: Colors.indigo))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class SecretaryPaymentsPage extends StatelessWidget {
  const SecretaryPaymentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final assignedDoctor = _assignedSecretaryDoctor();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Cobros del consultorio',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _HeroCard(
            accent: Colors.orange,
            icon: Icons.point_of_sale_outlined,
            title: 'Cobros de recepcion',
            subtitle:
                'Pagos, copagos y recibos asociados a ${assignedDoctor.name}.',
          ),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(
                child: _MetricCard(
                  label: 'Cobrado hoy',
                  value: 'RD\$ 18k',
                  accent: Colors.green,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _MetricCard(
                  label: 'Por validar',
                  value: '3',
                  accent: Colors.orange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const _SectionCard(
            title: 'Flujo de cobro',
            subtitle: 'La secretaria cobra y el medico ve el ingreso asociado.',
            child: Column(
              children: [
                _SecretaryPaymentFlowStep(
                  title: 'Paciente paga en recepcion',
                  detail: 'Tarjeta, efectivo o transferencia demo.',
                  color: Colors.blueGrey,
                ),
                SizedBox(height: 12),
                _SecretaryPaymentFlowStep(
                  title: 'Se valida ARS y copago',
                  detail: 'Autorizacion visual y recibo del paciente.',
                  color: Colors.orange,
                ),
                SizedBox(height: 12),
                _SecretaryPaymentFlowStep(
                  title: 'Ingreso visible para medico',
                  detail: 'El monto queda marcado para liquidacion semanal.',
                  color: Colors.green,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const _SectionCard(
            title: 'Cobros recientes',
            child: Column(
              children: [
                _SecretaryPaymentTile(
                  patient: 'Juan Perez',
                  concept: 'Consulta cardiologia',
                  amount: 'RD\$ 2,500',
                  method: 'Tarjeta Visa',
                  doctorShare: 'RD\$ 2,250',
                  status: 'Conciliado',
                  color: Colors.green,
                ),
                SizedBox(height: 12),
                _SecretaryPaymentTile(
                  patient: 'Ana Lora',
                  concept: 'Copago pendiente',
                  amount: 'RD\$ 800',
                  method: 'Recepcion',
                  doctorShare: 'Pendiente',
                  status: 'Por validar',
                  color: Colors.orange,
                ),
                SizedBox(height: 12),
                _SecretaryPaymentTile(
                  patient: 'Maria Garcia',
                  concept: 'Seguimiento',
                  amount: 'RD\$ 2,500',
                  method: 'Transferencia',
                  doctorShare: 'RD\$ 2,250',
                  status: 'Revision',
                  color: Colors.indigo,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SecretaryMessagesPage extends StatelessWidget {
  const SecretaryMessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MessagesPage(
      title: 'Chats del consultorio',
      conversations: secretaryConversations,
    );
  }
}

const DemoConversation secretaryDoctorChat = DemoConversation(
  id: 'secretary-doctor-chat',
  name: 'Dr. Carlos Rodriguez',
  roleLabel: 'Medico asignado',
  avatarUrl: 'https://i.pravatar.cc/300?u=secretary-doctor',
  lastMessage: 'Si llega Juan, pasalo a signos vitales antes de la consulta.',
  timeLabel: '5 min',
  unreadCount: 2,
  messages: [
    DemoChatMessage(
      text: 'Doctor, Juan Perez ya confirmo que viene en camino.',
      fromMe: true,
      timeLabel: '8:42 AM',
    ),
    DemoChatMessage(
      text: 'Perfecto. Si llega, pasalo a signos vitales antes de la consulta.',
      fromMe: false,
      timeLabel: '8:45 AM',
    ),
    DemoChatMessage(
      text: 'Tambien queda pendiente validar el copago de Ana Lora.',
      fromMe: true,
      timeLabel: '8:47 AM',
    ),
  ],
);

const List<DemoConversation> secretaryConversations = [
  secretaryDoctorChat,
  DemoConversation(
    id: 'secretary-patient-juan',
    name: 'Juan Perez',
    roleLabel: 'Paciente - 10:00 AM',
    avatarUrl: 'https://i.pravatar.cc/300?u=sec-juan',
    lastMessage: 'Estoy llegando en 10 minutos.',
    timeLabel: '12 min',
    unreadCount: 1,
    messages: [
      DemoChatMessage(
        text: 'Buenos dias, le recordamos su cita de cardiologia.',
        fromMe: true,
        timeLabel: '8:15 AM',
      ),
      DemoChatMessage(
        text: 'Estoy llegando en 10 minutos.',
        fromMe: false,
        timeLabel: '8:36 AM',
      ),
    ],
  ),
  DemoConversation(
    id: 'secretary-billing',
    name: 'Caja y facturacion',
    roleLabel: 'Soporte interno',
    avatarUrl: 'https://i.pravatar.cc/300?u=sec-billing',
    lastMessage: 'El copago quedo marcado para validacion.',
    timeLabel: '25 min',
    unreadCount: 0,
    messages: [
      DemoChatMessage(
        text: 'Necesito validar la autorizacion ARS de Ana Lora.',
        fromMe: true,
        timeLabel: '8:02 AM',
      ),
      DemoChatMessage(
        text: 'El copago quedo marcado para validacion.',
        fromMe: false,
        timeLabel: '8:09 AM',
      ),
    ],
  ),
];

Doctor _assignedSecretaryDoctor() {
  final assignedDoctorId = AuthService().currentUser?.assignedDoctorId;

  return mockDoctors.firstWhere(
    (doctor) => doctor.id == assignedDoctorId,
    orElse: () => mockDoctors.first,
  );
}

void _showSecretaryDemoMessage(BuildContext context) {
  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(
      const SnackBar(
        content: Text('Accion demo registrada para el consultorio'),
      ),
    );
}

class _SecretaryAssignedDoctorCard extends StatelessWidget {
  const _SecretaryAssignedDoctorCard({required this.doctorName});

  final String doctorName;

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: 'Asignacion actual',
      subtitle: 'Esta secretaria opera solo el consultorio asignado.',
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.indigo.withValues(alpha: 0.12),
            child: const Icon(Icons.badge_outlined, color: Colors.indigo),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Laura Gonzalez',
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                ),
                Text(
                  'Secretaria de $doctorName',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          const _StatusPill(label: 'Activa', color: Colors.green),
        ],
      ),
    );
  }
}

class _SecretaryActionTile extends StatelessWidget {
  const _SecretaryActionTile({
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
      width: 138,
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

class _SecretaryInfoLine extends StatelessWidget {
  const _SecretaryInfoLine({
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

class _SecretaryCommunicationTile extends StatelessWidget {
  const _SecretaryCommunicationTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.grey[50],
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: color.withValues(alpha: 0.12),
                child: Icon(icon, color: color),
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
                    Text(
                      subtitle,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    );
  }
}

class _SecretaryScheduleTile extends StatelessWidget {
  const _SecretaryScheduleTile({
    required this.time,
    required this.patient,
    required this.reason,
    required this.room,
    required this.status,
    this.onTap,
  });

  final String time;
  final String patient;
  final String reason;
  final String room;
  final String status;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.grey[50],
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              SizedBox(
                width: 74,
                child: Text(
                  time,
                  style: GoogleFonts.poppins(
                    color: Colors.indigo,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      patient,
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      '$reason - $room',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Editar cita',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.indigo[500],
                      ),
                    ),
                  ],
                ),
              ),
              _StatusPill(label: status, color: Colors.indigo),
              const Icon(
                Icons.chevron_right_rounded,
                color: Colors.grey,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SecretaryFieldLabel extends StatelessWidget {
  const _SecretaryFieldLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          color: Colors.grey[700],
        ),
      ),
    );
  }
}

class _SecretaryReadonlyBox extends StatelessWidget {
  const _SecretaryReadonlyBox({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[500]),
          ),
          const SizedBox(height: 4),
          Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

InputDecoration _secretaryInputDecoration(String label) {
  return InputDecoration(
    labelText: label,
    filled: true,
    fillColor: Colors.grey[50],
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Colors.blueGrey, width: 2),
    ),
  );
}
/*
                  ),
                ),
              ],
            ),
          ),
          _StatusPill(label: status, color: Colors.indigo),
        ],
      ),
    );
  }
}
*/

class _SecretaryPaymentFlowStep extends StatelessWidget {
  const _SecretaryPaymentFlowStep({
    required this.title,
    required this.detail,
    required this.color,
  });

  final String title;
  final String detail;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.12),
          child: Icon(Icons.check_circle_outline, color: color),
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
                detail,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SecretaryPaymentTile extends StatelessWidget {
  const _SecretaryPaymentTile({
    required this.patient,
    required this.concept,
    required this.amount,
    required this.method,
    required this.doctorShare,
    required this.status,
    required this.color,
  });

  final String patient;
  final String concept;
  final String amount;
  final String method;
  final String doctorShare;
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: color.withValues(alpha: 0.12),
                child: Icon(Icons.receipt_long_outlined, color: color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      patient,
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      concept,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                amount,
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _StatusPill(label: method, color: Colors.blueGrey),
              _StatusPill(label: 'Medico: $doctorShare', color: Colors.green),
              _StatusPill(label: status, color: color),
            ],
          ),
        ],
      ),
    );
  }
}

class _SecretaryPermissionTile extends StatelessWidget {
  const _SecretaryPermissionTile({
    required this.title,
    required this.detail,
    required this.color,
  });

  final String title;
  final String detail;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.check_circle_outline, color: color),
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
                  detail,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[700],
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

class _SecretaryRestrictedTile extends StatelessWidget {
  const _SecretaryRestrictedTile({required this.title, required this.detail});

  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.lock_outline, color: Colors.red[600]),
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
                  detail,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[700],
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
