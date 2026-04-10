import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'shared_design_pages.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 58, 20, 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blueGrey[900]!, Colors.blueGrey[700]!],
              ),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Administracion clínica',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Control operativo del hospital, usuarios, aprobaciones y supervision diaria.',
                  style: GoogleFonts.poppins(
                    color: Colors.white.withValues(alpha: 0.9),
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: const [
                    Expanded(
                      child: _AdminStatCard(
                        label: 'Sedes activas',
                        value: '3',
                        icon: Icons.apartment_outlined,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: _AdminStatCard(
                        label: 'Usuarios hoy',
                        value: '1.4k',
                        icon: Icons.groups_outlined,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Vistas rapidas',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _AdminShortcut(
                icon: Icons.verified_user_outlined,
                label: 'Aprobaciones',
                color: Colors.indigo,
                onTap: () => _push(context, const AdminDoctorApprovalsPage()),
              ),
              _AdminShortcut(
                icon: Icons.manage_accounts_outlined,
                label: 'Usuarios',
                color: Colors.blue,
                onTap: () => _push(context, const AdminUserManagementPage()),
              ),
              _AdminShortcut(
                icon: Icons.payments_outlined,
                label: 'Facturacion',
                color: Colors.green,
                onTap: () => _push(context, const AdminFinanceAuditPage()),
              ),
              _AdminShortcut(
                icon: Icons.local_hospital_outlined,
                label: 'Sedes',
                color: Colors.deepPurple,
                onTap: () => _push(context, const AdminFacilitiesPage()),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _AdminPanelCard(
            title: 'Alertas operativas',
            subtitle: 'Cosas que administracion deberia revisar primero.',
            child: Column(
              children: const [
                _AdminAlertTile(
                  title: '2 medicos pendientes de verificacion',
                  description:
                      'Exequatur o documentos clinicos siguen sin validar.',
                  color: Colors.indigo,
                ),
                SizedBox(height: 12),
                _AdminAlertTile(
                  title: '12 copagos por conciliar',
                  description:
                      'Pagos de recepcion pendientes de cierre en facturacion.',
                  color: Colors.orange,
                ),
                SizedBox(height: 12),
                _AdminAlertTile(
                  title: '1 sede con sobrecarga en agenda',
                  description:
                      'Consultorios 2 y 4 superan la ocupacion objetivo hoy.',
                  color: Colors.red,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _AdminPanelCard(
            title: 'Atajos de supervision',
            child: Column(
              children: [
                _AdminLinkTile(
                  icon: Icons.badge_outlined,
                  title: 'Gestion de usuarios',
                  subtitle: 'Pacientes, medicos, secretarias y permisos.',
                  color: Colors.blue,
                  onTap: () => _push(context, const AdminUserManagementPage()),
                ),
                const SizedBox(height: 12),
                _AdminLinkTile(
                  icon: Icons.rule_folder_outlined,
                  title: 'Roles y permisos',
                  subtitle:
                      'Accesos internos y modulos habilitados por perfil.',
                  color: Colors.cyan,
                  onTap: () =>
                      _push(context, const AdminRolesPermissionsPage()),
                ),
                const SizedBox(height: 12),
                _AdminLinkTile(
                  icon: Icons.support_agent_outlined,
                  title: 'Operacion y soporte',
                  subtitle: 'Panel de tickets internos y recepcion.',
                  color: Colors.blueGrey,
                  onTap: () => _push(context, const AdminSupportCenterPage()),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AdminManagementPage extends StatelessWidget {
  const AdminManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Gestion',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _AdminPanelCard(
            title: 'Modulos administrativos',
            subtitle:
                'Bloques clave para operar una clínica u hospital desde la app.',
            child: Column(
              children: [
                _AdminLinkTile(
                  icon: Icons.manage_accounts_outlined,
                  title: 'Usuarios y cuentas',
                  subtitle:
                      'Altas, estados, bloqueos, asignacion de sedes y perfiles.',
                  color: Colors.blue,
                  onTap: () => _push(context, const AdminUserManagementPage()),
                ),
                const SizedBox(height: 12),
                _AdminLinkTile(
                  icon: Icons.verified_user_outlined,
                  title: 'Aprobacion de medicos',
                  subtitle:
                      'Revision de exequatur, documentos y activacion en agenda.',
                  color: Colors.indigo,
                  onTap: () => _push(context, const AdminDoctorApprovalsPage()),
                ),
                const SizedBox(height: 12),
                _AdminLinkTile(
                  icon: Icons.local_hospital_outlined,
                  title: 'Sedes y consultorios',
                  subtitle:
                      'Capacidad, ocupacion, horarios institucionales y recursos.',
                  color: Colors.deepPurple,
                  onTap: () => _push(context, const AdminFacilitiesPage()),
                ),
                const SizedBox(height: 12),
                _AdminLinkTile(
                  icon: Icons.payments_outlined,
                  title: 'Facturacion y auditoria',
                  subtitle: 'Conciliacion de pagos, ARS y control de ingresos.',
                  color: Colors.green,
                  onTap: () => _push(context, const AdminFinanceAuditPage()),
                ),
                const SizedBox(height: 12),
                _AdminLinkTile(
                  icon: Icons.rule_folder_outlined,
                  title: 'Roles y permisos',
                  subtitle:
                      'Control de acceso por modulo para admin, medico y secretaria.',
                  color: Colors.cyan,
                  onTap: () =>
                      _push(context, const AdminRolesPermissionsPage()),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _AdminPanelCard(
            title: 'Operacion interna',
            child: Column(
              children: [
                _AdminMiniInfo(
                  label: 'Check-in institucional',
                  value: 'Recepcion, admision y preconsulta centralizadas.',
                ),
                const SizedBox(height: 10),
                _AdminMiniInfo(
                  label: 'Escalamiento',
                  value:
                      'Casos referidos, cambios de agenda y soporte administrativo.',
                ),
                const SizedBox(height: 10),
                _AdminMiniInfo(
                  label: 'Trazabilidad',
                  value:
                      'Todo movimiento debe quedar visible para auditoria interna.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AdminReportsPage extends StatelessWidget {
  const AdminReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Reportes',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: const [
              Expanded(
                child: _ReportMetricCard(
                  label: 'Ocupacion',
                  value: '82%',
                  hint: 'Meta semanal',
                  color: Colors.indigo,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _ReportMetricCard(
                  label: 'No show',
                  value: '6%',
                  hint: 'Ultimos 30 dias',
                  color: Colors.orange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              Expanded(
                child: _ReportMetricCard(
                  label: 'Facturacion',
                  value: 'RD\$ 2.8M',
                  hint: 'Mes actual',
                  color: Colors.green,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _ReportMetricCard(
                  label: 'Satisfaccion',
                  value: '4.8',
                  hint: 'Promedio global',
                  color: Colors.blue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _AdminPanelCard(
            title: 'Indicadores ejecutivos',
            child: Column(
              children: const [
                _AdminAlertTile(
                  title: 'Cardiologia lidera ingresos del mes',
                  description:
                      '23% del total institucional, seguida por ginecologia.',
                  color: Colors.green,
                ),
                SizedBox(height: 12),
                _AdminAlertTile(
                  title: 'Pico de demanda en horario matutino',
                  description:
                      'Entre 8:00 AM y 11:00 AM se concentran las citas presenciales.',
                  color: Colors.indigo,
                ),
                SizedBox(height: 12),
                _AdminAlertTile(
                  title: 'Aumentaron los cambios de cita',
                  description:
                      'Se recomienda revisar disponibilidad y buffers de agenda.',
                  color: Colors.orange,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _AdminPanelCard(
            title: 'Exportes simulados',
            child: Column(
              children: [
                _AdminLinkTile(
                  icon: Icons.query_stats_outlined,
                  title: 'Rendimiento por especialidad',
                  subtitle: 'Comparativo de citas, ingresos y ocupacion.',
                  color: Colors.indigo,
                  onTap: () => _push(context, const AdminFinanceAuditPage()),
                ),
                const SizedBox(height: 12),
                _AdminLinkTile(
                  icon: Icons.receipt_long_outlined,
                  title: 'Auditoria de pagos',
                  subtitle: 'Copagos, ARS y conciliacion operativa.',
                  color: Colors.green,
                  onTap: () => _push(context, const AdminFinanceAuditPage()),
                ),
                const SizedBox(height: 12),
                _AdminLinkTile(
                  icon: Icons.people_alt_outlined,
                  title: 'Capacidad por sede',
                  subtitle: 'Carga de pacientes, consultorios y recepcion.',
                  color: Colors.deepPurple,
                  onTap: () => _push(context, const AdminFacilitiesPage()),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AdminUserManagementPage extends StatelessWidget {
  const AdminUserManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _AdminDetailPage(
      title: 'Usuarios y cuentas',
      accent: Colors.blue,
      subtitle:
          'Alta, suspension y control visual de pacientes, medicos y personal.',
      children: const [
        _AdminAlertTile(
          title: '1,482 pacientes activos',
          description:
              'Con historial, pagos y documentos dentro de la plataforma.',
          color: Colors.blue,
        ),
        SizedBox(height: 12),
        _AdminAlertTile(
          title: '84 medicos habilitados',
          description: '11 en revision, 4 con documentos por actualizar.',
          color: Colors.indigo,
        ),
        SizedBox(height: 12),
        _AdminAlertTile(
          title: '26 usuarios internos',
          description: 'Secretarias, administracion y soporte operativo.',
          color: Colors.cyan,
        ),
      ],
    );
  }
}

class AdminDoctorApprovalsPage extends StatelessWidget {
  const AdminDoctorApprovalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _AdminDetailPage(
      title: 'Aprobacion de medicos',
      accent: Colors.indigo,
      subtitle:
          'Revision institucional de documentos, especialidades y activacion.',
      children: const [
        _AdminAlertTile(
          title: 'Dra. Elena Vargas',
          description:
              'Exequatur cargado. Falta validar certificacion de especialidad.',
          color: Colors.indigo,
        ),
        SizedBox(height: 12),
        _AdminAlertTile(
          title: 'Dr. Rafael Mendez',
          description:
              'Aprobado para agenda virtual. Pendiente sede presencial.',
          color: Colors.green,
        ),
        SizedBox(height: 12),
        _AdminAlertTile(
          title: 'Dra. Sofia Peña',
          description:
              'Documento de identidad vencido. Requiere reenviar archivo.',
          color: Colors.orange,
        ),
      ],
    );
  }
}

class AdminFacilitiesPage extends StatelessWidget {
  const AdminFacilitiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _AdminDetailPage(
      title: 'Sedes y consultorios',
      accent: Colors.deepPurple,
      subtitle:
          'Configuracion visual de capacidad, consultorios, horarios y recepcion.',
      children: const [
        _AdminAlertTile(
          title: 'Sede Santo Domingo',
          description: '12 consultorios activos · ocupacion del dia: 88%',
          color: Colors.deepPurple,
        ),
        SizedBox(height: 12),
        _AdminAlertTile(
          title: 'Sede Santiago',
          description: '6 consultorios activos · recepcion con flujo normal.',
          color: Colors.blue,
        ),
        SizedBox(height: 12),
        _AdminAlertTile(
          title: 'Unidad virtual',
          description: '34 citas remotas agendadas para hoy.',
          color: Colors.teal,
        ),
      ],
    );
  }
}

class AdminFinanceAuditPage extends StatelessWidget {
  const AdminFinanceAuditPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _AdminDetailPage(
      title: 'Facturacion y auditoria',
      accent: Colors.green,
      subtitle:
          'Conciliacion de pagos, ARS, copagos y validaciones financieras.',
      children: const [
        _AdminAlertTile(
          title: 'RD\$ 426k conciliados hoy',
          description: 'Cobros cerrados entre recepcion, web y transferencias.',
          color: Colors.green,
        ),
        SizedBox(height: 12),
        _AdminAlertTile(
          title: '17 reclamos ARS abiertos',
          description: 'Pendientes de respuesta por cobertura o codificacion.',
          color: Colors.orange,
        ),
        SizedBox(height: 12),
        _AdminAlertTile(
          title: '3 alertas de auditoria',
          description:
              'Montos duplicados y una factura pendiente de anulacion.',
          color: Colors.red,
        ),
      ],
    );
  }
}

class AdminRolesPermissionsPage extends StatelessWidget {
  const AdminRolesPermissionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _AdminDetailPage(
      title: 'Roles y permisos',
      accent: Colors.cyan,
      subtitle:
          'Matriz interna de acceso para administracion, medicos, pacientes y secretaria.',
      children: const [
        _AdminAlertTile(
          title: 'Admin general',
          description:
              'Acceso a usuarios, reportes, sedes, finanzas y auditoria.',
          color: Colors.cyan,
        ),
        SizedBox(height: 12),
        _AdminAlertTile(
          title: 'Medico',
          description: 'Citas, pacientes, historiales, recetas y referencias.',
          color: Colors.indigo,
        ),
        SizedBox(height: 12),
        _AdminAlertTile(
          title: 'Secretaria',
          description:
              'Check-in, pagos de recepcion, agenda y soporte operativo.',
          color: Colors.blueGrey,
        ),
      ],
    );
  }
}

class AdminSupportCenterPage extends StatelessWidget {
  const AdminSupportCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _AdminDetailPage(
      title: 'Operacion y soporte',
      accent: Colors.blueGrey,
      subtitle:
          'Escalamiento interno, tickets, soporte a recepcion y mensajes institucionales.',
      children: [
        const _AdminAlertTile(
          title: '4 tickets internos abiertos',
          description: '2 de agenda, 1 de facturacion y 1 de acceso a cuenta.',
          color: Colors.blueGrey,
        ),
        const SizedBox(height: 12),
        const _AdminAlertTile(
          title: 'Recepcion solicita refuerzo',
          description:
              'Sede principal reporta alto flujo de pacientes en la manana.',
          color: Colors.orange,
        ),
        const SizedBox(height: 12),
        _AdminLinkTile(
          icon: Icons.chat_bubble_outline,
          title: 'Abrir bandeja de soporte',
          subtitle: 'Mensajes demo entre administracion y operacion.',
          color: Colors.blue,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const MessagesPage(title: 'Soporte interno'),
            ),
          ),
        ),
      ],
    );
  }
}

class _AdminDetailPage extends StatelessWidget {
  const _AdminDetailPage({
    required this.title,
    required this.accent,
    required this.subtitle,
    required this.children,
  });

  final String title;
  final Color accent;
  final String subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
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
          Container(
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
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    color: Colors.white.withValues(alpha: 0.92),
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          ...children,
        ],
      ),
    );
  }
}

class _AdminPanelCard extends StatelessWidget {
  const _AdminPanelCard({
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

class _AdminShortcut extends StatelessWidget {
  const _AdminShortcut({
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
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: 145,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 10),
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

class _AdminLinkTile extends StatelessWidget {
  const _AdminLinkTile({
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
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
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

class _AdminAlertTile extends StatelessWidget {
  const _AdminAlertTile({
    required this.title,
    required this.description,
    required this.color,
  });

  final String title;
  final String description;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.18)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.12),
            child: Icon(Icons.campaign_outlined, color: color),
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
                    height: 1.45,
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

class _AdminMiniInfo extends StatelessWidget {
  const _AdminMiniInfo({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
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
    );
  }
}

class _AdminStatCard extends StatelessWidget {
  const _AdminStatCard({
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
        color: Colors.white.withValues(alpha: 0.12),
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

class _ReportMetricCard extends StatelessWidget {
  const _ReportMetricCard({
    required this.label,
    required this.value,
    required this.hint,
    required this.color,
  });

  final String label;
  final String value;
  final String hint;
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
          Text(
            label,
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            hint,
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }
}

void _push(BuildContext context, Widget page) {
  Navigator.push(context, MaterialPageRoute(builder: (_) => page));
}
