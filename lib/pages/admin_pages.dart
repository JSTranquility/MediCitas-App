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
        _BillingSummaryGrid(),
        SizedBox(height: 16),
        _AdminPanelCard(
          title: 'Facturas del dia',
          subtitle:
              'Vista demo con metodo de pago, autorizacion ARS, copago y recibo.',
          child: Column(
            children: [
              _BillingInvoiceTile(
                invoice: 'FAC-2026-0410-018',
                patient: 'Juan Perez',
                concept: 'Consulta cardiologia',
                amount: 'RD\$ 2,500',
                method: 'Tarjeta Visa',
                insurance: 'ARS Humano',
                authorization: 'AUT-HUM-88421',
                status: 'Conciliada',
                color: Colors.green,
              ),
              SizedBox(height: 12),
              _BillingInvoiceTile(
                invoice: 'FAC-2026-0410-019',
                patient: 'Ana Lora',
                concept: 'Copago ginecologia',
                amount: 'RD\$ 800',
                method: 'Recepcion',
                insurance: 'ARS Universal',
                authorization: 'Pendiente',
                status: 'Por validar',
                color: Colors.orange,
              ),
              SizedBox(height: 12),
              _BillingInvoiceTile(
                invoice: 'FAC-2026-0410-020',
                patient: 'Maria Garcia',
                concept: 'Consulta seguimiento',
                amount: 'RD\$ 2,500',
                method: 'Transferencia',
                insurance: 'ARS Palic',
                authorization: 'AUT-PAL-22910',
                status: 'Revision',
                color: Colors.indigo,
              ),
            ],
          ),
        ),
        SizedBox(height: 16),
        _AdminPanelCard(
          title: 'Autorizaciones ARS',
          subtitle:
              'Control visual para aprobar coberturas antes de cerrar caja.',
          child: Column(
            children: [
              _InsuranceAuthorizationTile(
                provider: 'ARS Humano',
                coverage: '80% consulta ambulatoria',
                code: 'AUT-HUM-88421',
                status: 'Aprobada',
                color: Colors.green,
              ),
              SizedBox(height: 12),
              _InsuranceAuthorizationTile(
                provider: 'ARS Universal',
                coverage: 'Pendiente de elegibilidad',
                code: 'Solicitud abierta',
                status: 'En revision',
                color: Colors.orange,
              ),
              SizedBox(height: 12),
              _InsuranceAuthorizationTile(
                provider: 'ARS Palic',
                coverage: '70% consulta virtual',
                code: 'AUT-PAL-22910',
                status: 'Validada',
                color: Colors.indigo,
              ),
            ],
          ),
        ),
        SizedBox(height: 16),
        _AdminPanelCard(
          title: 'Recibo simulado',
          subtitle: 'Preview administrativo para caja, paciente y auditoria.',
          child: _AdminReceiptPreview(),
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
        _PermissionOverviewGrid(),
        SizedBox(height: 16),
        _AdminPanelCard(
          title: 'Matriz de permisos',
          subtitle:
              'Diseno demo para activar o limitar modulos por rol interno.',
          child: Column(
            children: [
              _PermissionModuleRow(
                module: 'Ver pacientes',
                admin: 'Total',
                doctor: 'Asignados',
                secretary: 'Agenda',
                color: Colors.blue,
              ),
              SizedBox(height: 12),
              _PermissionModuleRow(
                module: 'Editar citas',
                admin: 'Total',
                doctor: 'Solo notas',
                secretary: 'Reagendar',
                color: Colors.indigo,
              ),
              SizedBox(height: 12),
              _PermissionModuleRow(
                module: 'Aprobar medicos',
                admin: 'Total',
                doctor: 'No',
                secretary: 'No',
                color: Colors.cyan,
              ),
              SizedBox(height: 12),
              _PermissionModuleRow(
                module: 'Exportar reportes',
                admin: 'Total',
                doctor: 'Propios',
                secretary: 'Caja',
                color: Colors.green,
              ),
              SizedBox(height: 12),
              _PermissionModuleRow(
                module: 'Facturacion',
                admin: 'Auditar',
                doctor: 'Ingresos',
                secretary: 'Cobrar',
                color: Colors.orange,
              ),
            ],
          ),
        ),
        SizedBox(height: 16),
        _AdminPanelCard(
          title: 'Plantillas por rol',
          subtitle: 'Perfiles listos para asignar sin configurar desde cero.',
          child: Column(
            children: [
              _PermissionTemplateTile(
                role: 'Admin general',
                description:
                    'Usuarios, reportes, sedes, finanzas, auditoria y permisos.',
                enabledCount: '12 permisos activos',
                color: Colors.cyan,
              ),
              SizedBox(height: 12),
              _PermissionTemplateTile(
                role: 'Medico especialista',
                description:
                    'Citas propias, pacientes asignados, recetas y referencias.',
                enabledCount: '8 permisos activos',
                color: Colors.indigo,
              ),
              SizedBox(height: 12),
              _PermissionTemplateTile(
                role: 'Secretaria de sede',
                description:
                    'Check-in, pagos de recepcion, agenda y soporte operativo.',
                enabledCount: '7 permisos activos',
                color: Colors.blueGrey,
              ),
            ],
          ),
        ),
        SizedBox(height: 16),
        _AdminPanelCard(
          title: 'Auditoria de accesos',
          subtitle: 'Registro visual de cambios sensibles.',
          child: Column(
            children: [
              _PermissionAuditTile(
                title: 'Patricia activo exportacion de reportes',
                detail: 'Rol Admin general - hace 12 min',
                color: Colors.green,
              ),
              SizedBox(height: 12),
              _PermissionAuditTile(
                title: 'Secretaria Laura intento aprobar medico',
                detail: 'Acceso bloqueado por permisos - hace 28 min',
                color: Colors.red,
              ),
              SizedBox(height: 12),
              _PermissionAuditTile(
                title: 'Dr. Carlos consulto ingresos propios',
                detail: 'Permiso Medico especialista - hace 1 h',
                color: Colors.indigo,
              ),
            ],
          ),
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

class _BillingSummaryGrid extends StatelessWidget {
  const _BillingSummaryGrid();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        Row(
          children: [
            Expanded(
              child: _BillingMetricCard(
                label: 'Conciliado hoy',
                value: 'RD\$ 426k',
                icon: Icons.task_alt_outlined,
                color: Colors.green,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _BillingMetricCard(
                label: 'Copagos abiertos',
                value: '12',
                icon: Icons.point_of_sale_outlined,
                color: Colors.orange,
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _BillingMetricCard(
                label: 'ARS en revision',
                value: '17',
                icon: Icons.health_and_safety_outlined,
                color: Colors.indigo,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _BillingMetricCard(
                label: 'Alertas auditoria',
                value: '3',
                icon: Icons.warning_amber_outlined,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _BillingMetricCard extends StatelessWidget {
  const _BillingMetricCard({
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
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}

class _BillingInvoiceTile extends StatelessWidget {
  const _BillingInvoiceTile({
    required this.invoice,
    required this.patient,
    required this.concept,
    required this.amount,
    required this.method,
    required this.insurance,
    required this.authorization,
    required this.status,
    required this.color,
  });

  final String invoice;
  final String patient;
  final String concept;
  final String amount;
  final String method;
  final String insurance;
  final String authorization;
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
            crossAxisAlignment: CrossAxisAlignment.start,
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
                      invoice,
                      style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '$patient - $concept',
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
              _AdminMiniPill(label: method, color: Colors.blueGrey),
              _AdminMiniPill(label: insurance, color: Colors.indigo),
              _AdminMiniPill(label: authorization, color: Colors.deepPurple),
              _AdminMiniPill(label: status, color: color),
            ],
          ),
        ],
      ),
    );
  }
}

class _InsuranceAuthorizationTile extends StatelessWidget {
  const _InsuranceAuthorizationTile({
    required this.provider,
    required this.coverage,
    required this.code,
    required this.status,
    required this.color,
  });

  final String provider;
  final String coverage;
  final String code;
  final String status;
  final Color color;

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
            backgroundColor: color.withValues(alpha: 0.12),
            child: Icon(Icons.verified_outlined, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  provider,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  coverage,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                _AdminMiniPill(label: code, color: color),
              ],
            ),
          ),
          const SizedBox(width: 10),
          _AdminMiniPill(label: status, color: color),
        ],
      ),
    );
  }
}

class _AdminReceiptPreview extends StatelessWidget {
  const _AdminReceiptPreview();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.green.withValues(alpha: 0.18)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _QrPreview(color: Colors.green),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Recibo RC-2026-0410-018',
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(
                  'Paciente: Juan Perez\nMetodo: Tarjeta Visa\nCopago: RD\$ 500\nARS: RD\$ 2,000',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    height: 1.55,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 10),
                const _AdminMiniPill(
                  label: 'Codigo VER-MCRD-88421',
                  color: Colors.green,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PermissionOverviewGrid extends StatelessWidget {
  const _PermissionOverviewGrid();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        Row(
          children: [
            Expanded(
              child: _PermissionMetricCard(
                label: 'Roles activos',
                value: '4',
                color: Colors.cyan,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _PermissionMetricCard(
                label: 'Permisos editables',
                value: '21',
                color: Colors.indigo,
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _PermissionMetricCard(
                label: 'Accesos bloqueados',
                value: '6',
                color: Colors.red,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _PermissionMetricCard(
                label: 'Cambios hoy',
                value: '9',
                color: Colors.green,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _PermissionMetricCard extends StatelessWidget {
  const _PermissionMetricCard({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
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
          Icon(Icons.admin_panel_settings_outlined, color: color),
          const SizedBox(height: 10),
          Text(
            value,
            style: GoogleFonts.poppins(
              color: color,
              fontSize: 24,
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

class _PermissionModuleRow extends StatelessWidget {
  const _PermissionModuleRow({
    required this.module,
    required this.admin,
    required this.doctor,
    required this.secretary,
    required this.color,
  });

  final String module;
  final String admin;
  final String doctor;
  final String secretary;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.rule_outlined, size: 18, color: color),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  module,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _PermissionStateChip(role: 'Admin', value: admin, color: color),
              _PermissionStateChip(
                role: 'Medico',
                value: doctor,
                color: Colors.indigo,
              ),
              _PermissionStateChip(
                role: 'Secretaria',
                value: secretary,
                color: Colors.blueGrey,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PermissionStateChip extends StatelessWidget {
  const _PermissionStateChip({
    required this.role,
    required this.value,
    required this.color,
  });

  final String role;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final disabled = value == 'No';
    final chipColor = disabled ? Colors.red : color;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: chipColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        '$role: $value',
        style: GoogleFonts.poppins(
          color: chipColor,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _PermissionTemplateTile extends StatelessWidget {
  const _PermissionTemplateTile({
    required this.role,
    required this.description,
    required this.enabledCount,
    required this.color,
  });

  final String role;
  final String description;
  final String enabledCount;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.12)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.12),
            child: Icon(Icons.badge_outlined, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  role,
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
                const SizedBox(height: 8),
                _AdminMiniPill(label: enabledCount, color: color),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PermissionAuditTile extends StatelessWidget {
  const _PermissionAuditTile({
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
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.history_outlined, size: 18, color: color),
        ),
        const SizedBox(width: 12),
        Expanded(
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
        ),
      ],
    );
  }
}

class _AdminMiniPill extends StatelessWidget {
  const _AdminMiniPill({required this.label, required this.color});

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

class _QrPreview extends StatelessWidget {
  const _QrPreview({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    const filledIndexes = {
      0,
      1,
      2,
      4,
      5,
      8,
      10,
      11,
      13,
      16,
      18,
      19,
      20,
      22,
      24,
      26,
      27,
      30,
      32,
      34,
      36,
      38,
      39,
      40,
      42,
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
