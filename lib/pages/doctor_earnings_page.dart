import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/experience_demo_data.dart';
import 'shared_design_pages.dart';

class DoctorEarningsPage extends StatelessWidget {
  const DoctorEarningsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final doctorPayments = [
      const DemoPayment(
        id: 'doc-pay-1',
        title: 'Consulta cardiologia - Juan Perez',
        amountLabel: 'RD\$ 2,500',
        methodLabel: 'Transferencia semanal',
        dateLabel: '09 Apr 2026',
        statusLabel: 'Pagado',
      ),
      const DemoPayment(
        id: 'doc-pay-2',
        title: 'Consulta seguimiento - Maria Garcia',
        amountLabel: 'RD\$ 2,500',
        methodLabel: 'Tarjeta procesada',
        dateLabel: '06 Apr 2026',
        statusLabel: 'Pagado',
      ),
      const DemoPayment(
        id: 'doc-pay-3',
        title: 'Copago pendiente - Ana Lora',
        amountLabel: 'RD\$ 800',
        methodLabel: 'Recepcion',
        dateLabel: '18 Apr 2026',
        statusLabel: 'Pendiente',
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Ingresos',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.green[700]!, Colors.green[500]!],
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Balance del mes',
                  style: GoogleFonts.poppins(color: Colors.white70),
                ),
                const SizedBox(height: 6),
                Text(
                  'RD\$ 125,400',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: const [
                    Expanded(
                      child: _EarningStatTile(
                        label: 'Liquidado',
                        value: 'RD\$ 98k',
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: _EarningStatTile(
                        label: 'Pendiente',
                        value: 'RD\$ 27k',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _EarningShortcut(
                icon: Icons.payments_outlined,
                label: 'Centro de cobros',
                color: Colors.green,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PaymentsPage(
                        title: 'Cobros del medico',
                        payments: doctorPayments,
                        doctorMode: true,
                      ),
                    ),
                  );
                },
              ),
              _EarningShortcut(
                icon: Icons.task_alt_outlined,
                label: 'Completar perfil',
                color: Colors.indigo,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CompleteProfilePage(
                        userName: 'Dr. Carlos Rodriguez',
                        isDoctor: true,
                      ),
                    ),
                  );
                },
              ),
              _EarningShortcut(
                icon: Icons.support_agent_outlined,
                label: 'Secretaria',
                color: Colors.blueGrey,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SecretaryDashboardPage(),
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cuenta de liquidacion',
                  style: GoogleFonts.poppins(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                _EarningInfoRow('Banco', 'Banco Popular'),
                _EarningInfoRow('Frecuencia', 'Cada viernes'),
                _EarningInfoRow('Facturacion', 'Automatica'),
                _EarningInfoRow('Estado', 'Configuracion lista', isLast: true),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...doctorPayments.map(
            (payment) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.green.withValues(alpha: 0.12),
                    child: const Icon(Icons.attach_money, color: Colors.green),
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
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        payment.amountLabel,
                        style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        payment.statusLabel,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: payment.statusLabel == 'Pagado'
                              ? Colors.green
                              : Colors.orange,
                        ),
                      ),
                    ],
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

class _EarningStatTile extends StatelessWidget {
  const _EarningStatTile({required this.label, required this.value});

  final String label;
  final String value;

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
          Text(
            value,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: GoogleFonts.poppins(color: Colors.white70)),
        ],
      ),
    );
  }
}

class _EarningShortcut extends StatelessWidget {
  const _EarningShortcut({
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

class _EarningInfoRow extends StatelessWidget {
  const _EarningInfoRow(this.label, this.value, {this.isLast = false});

  final String label;
  final String value;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 10),
      child: Row(
        children: [
          SizedBox(
            width: 100,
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
