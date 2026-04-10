import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/experience_demo_data.dart';
import '../models/doctor.dart';
import '../models/user.dart';
import 'admin_pages.dart';
import 'doctor_earnings_page.dart';
import 'doctor_patients_page.dart';
import 'notifications_page.dart';
import 'shared_design_pages.dart';

Widget buildPatientPersonalInfoPage(User user) => _SimpleInfoPage(
  title: 'Datos personales',
  subtitle: 'Resumen basico del paciente y acceso a completar perfil.',
  accentColor: Colors.blue,
  rows: [
    _InfoLine('Nombre', user.name),
    _InfoLine('Correo', user.email),
    _InfoLine('Telefono', user.phone),
    _InfoLine('Cedula', user.cedula ?? '001-0000000-0'),
  ],
  actions: [
    _PageAction(
      icon: Icons.task_alt_outlined,
      title: 'Completar perfil',
      subtitle: 'Documentos, alergias y contacto de emergencia.',
      color: Colors.indigo,
      pageBuilder: (_) =>
          CompleteProfilePage(userName: user.name, isDoctor: false),
    ),
  ],
);

Widget buildPatientMedicalHistoryPage(User user) => _ProfileHubPage(
  title: 'Historial medico',
  subtitle:
      'Historiales, resultados, recetas, referencias y archivos del paciente.',
  accentColor: Colors.red,
  actions: [
    _PageAction(
      icon: Icons.description_outlined,
      title: 'Ultimo historial',
      subtitle: 'Abrir documento clinico principal.',
      color: Colors.indigo,
      pageBuilder: (_) =>
          MedicalRecordDetailPage(record: cardioRecord, patientName: user.name),
    ),
    _PageAction(
      icon: Icons.biotech_outlined,
      title: 'Resultados',
      subtitle: 'Laboratorios y estudios recientes.',
      color: Colors.teal,
      pageBuilder: (_) => const LabResultsPage(),
    ),
    _PageAction(
      icon: Icons.medication_outlined,
      title: 'Receta',
      subtitle: 'Medicaciones e indicaciones vigentes.',
      color: Colors.green,
      pageBuilder: (_) =>
          const PrescriptionDetailPage(prescription: cardioPrescription),
    ),
    _PageAction(
      icon: Icons.compare_arrows_outlined,
      title: 'Referencia',
      subtitle: 'Seguimiento a otro especialista.',
      color: Colors.orange,
      pageBuilder: (_) => const ReferralDetailPage(referral: nutritionReferral),
    ),
    _PageAction(
      icon: Icons.folder_copy_outlined,
      title: 'Documentos',
      subtitle: 'Archivos medicos y comprobantes.',
      color: Colors.deepPurple,
      pageBuilder: (_) => const DocumentCenterPage(),
    ),
  ],
);

Widget buildPatientInsuranceAndPaymentsPage(User user) => const PaymentsPage(
  title: 'Seguros y pagos',
  subtitle: 'Cobertura, copagos, reembolsos y metodos guardados.',
);

Widget buildPatientNotificationsPage() => const NotificationsPage();

Widget buildPatientPrivacyPage(User user) => _SimpleInfoPage(
  title: 'Privacidad y seguridad',
  subtitle: 'Vista de sesiones, permisos y control de cuenta.',
  accentColor: Colors.teal,
  rows: [
    _InfoLine('Usuario', user.name),
    _InfoLine('Biometria', 'Activa'),
    _InfoLine('Sesiones', '2 dispositivos conectados'),
    _InfoLine('Permisos', 'Historial y notificaciones autorizados'),
  ],
);

Widget buildPatientPreferencesPage() =>
    const CompleteProfilePage(userName: 'Paciente demo', isDoctor: false);

Widget buildDoctorProfessionalProfilePage(User user, Doctor? doctor) =>
    CompleteProfilePage(userName: user.name, isDoctor: true);

Widget buildDoctorClinicSettingsPage(User user, Doctor? doctor) =>
    _ProfileHubPage(
      title: 'Consultorio y atencion',
      subtitle: 'Herramientas operativas para agenda, recepcion y contacto.',
      accentColor: Colors.blueGrey,
      actions: [
        _PageAction(
          icon: Icons.calendar_month_outlined,
          title: 'Agenda visual',
          subtitle: 'Bloques y flujo diario de pacientes.',
          color: Colors.indigo,
          pageBuilder: (_) => const DoctorScheduleCalendarPage(),
        ),
        _PageAction(
          icon: Icons.support_agent_outlined,
          title: 'Panel de secretaria',
          subtitle: 'Check-in, recepcion y validacion de pagos.',
          color: Colors.blueGrey,
          pageBuilder: (_) => const SecretaryDashboardPage(),
        ),
        _PageAction(
          icon: Icons.chat_bubble_outline,
          title: 'Mensajes del consultorio',
          subtitle: 'Canales activos con pacientes y recepcion.',
          color: Colors.blue,
          pageBuilder: (_) =>
              const MessagesPage(title: 'Mensajes del consultorio'),
        ),
      ],
    );

Widget buildDoctorAvailabilityPage(User user, Doctor? doctor) =>
    const DoctorScheduleCalendarPage();

Widget buildDoctorDocumentsPage(User user, Doctor? doctor) =>
    const DocumentCenterPage(title: 'Documentos profesionales');

Widget buildDoctorEarningsSettingsPage(User user, Doctor? doctor) =>
    const DoctorEarningsPage();

Widget buildDoctorNotificationsPage() => const NotificationsPage();

Widget buildDoctorPrivacyPage(User user) => _SimpleInfoPage(
  title: 'Privacidad y seguridad',
  subtitle: 'Control de visibilidad profesional y dispositivos conectados.',
  accentColor: Colors.red,
  rows: const [
    _InfoLine('2FA', 'Disponible'),
    _InfoLine('Dispositivos', 'Tablet del consultorio y telefono personal'),
    _InfoLine('Perfil publico', 'Visible y verificado'),
    _InfoLine('Permisos', 'Acceso interno solo para consulta clinica'),
  ],
);

Widget buildDoctorPreferencesPage() =>
    const CompleteProfilePage(userName: 'Dr. Carlos Rodriguez', isDoctor: true);

Widget buildAdminAccountPage(User user) => _SimpleInfoPage(
  title: 'Perfil administrativo',
  subtitle: 'Datos del equipo administrativo o de recepción.',
  accentColor: Colors.blueGrey,
  rows: [
    _InfoLine('Nombre', user.name),
    _InfoLine('Correo', user.email),
    _InfoLine('Telefono', user.phone),
    _InfoLine(
      'Rol',
      user.role == UserRole.secretario ? 'Secretaria' : 'Administracion',
    ),
  ],
  actions: [
    _PageAction(
      icon: Icons.task_alt_outlined,
      title: 'Completar panel',
      subtitle: 'Ajustes del perfil interno y accesos rápidos.',
      color: Colors.indigo,
      pageBuilder: (_) =>
          CompleteProfilePage(userName: user.name, isDoctor: true),
    ),
  ],
);

Widget buildAdminOperationsPage(User user) => _ProfileHubPage(
  title: 'Operación administrativa',
  subtitle:
      'Acceso al panel principal, gestión interna y soporte institucional.',
  accentColor: Colors.blueGrey,
  actions: [
    _PageAction(
      icon: Icons.admin_panel_settings_outlined,
      title: 'Dashboard administrativo',
      subtitle: 'Vista global del hospital o clínica.',
      color: Colors.blueGrey,
      pageBuilder: (_) => const AdminDashboardPage(),
    ),
    _PageAction(
      icon: Icons.manage_accounts_outlined,
      title: 'Gestión de módulos',
      subtitle: 'Usuarios, médicos, sedes, permisos y operación.',
      color: Colors.indigo,
      pageBuilder: (_) => const AdminManagementPage(),
    ),
    _PageAction(
      icon: Icons.support_agent_outlined,
      title: 'Soporte y operación',
      subtitle: 'Tickets internos, recepción y escalamiento.',
      color: Colors.green,
      pageBuilder: (_) => const AdminSupportCenterPage(),
    ),
  ],
);

Widget buildAdminReportsHubPage(User user) => _ProfileHubPage(
  title: 'Reportes y supervisión',
  subtitle: 'KPIs, finanzas, sedes y trazabilidad administrativa.',
  accentColor: Colors.green,
  actions: [
    _PageAction(
      icon: Icons.query_stats_outlined,
      title: 'Reportes ejecutivos',
      subtitle: 'Ocupación, no show, facturación y satisfacción.',
      color: Colors.green,
      pageBuilder: (_) => const AdminReportsPage(),
    ),
    _PageAction(
      icon: Icons.payments_outlined,
      title: 'Auditoría financiera',
      subtitle: 'Pagos, conciliaciones, ARS y alertas contables.',
      color: Colors.orange,
      pageBuilder: (_) => const AdminFinanceAuditPage(),
    ),
    _PageAction(
      icon: Icons.apartment_outlined,
      title: 'Capacidad por sede',
      subtitle: 'Consultorios, ocupación y recursos físicos.',
      color: Colors.deepPurple,
      pageBuilder: (_) => const AdminFacilitiesPage(),
    ),
  ],
);

Widget buildAdminGovernancePage(User user) => _ProfileHubPage(
  title: 'Gobernanza y permisos',
  subtitle: 'Control de acceso, validaciones y políticas internas.',
  accentColor: Colors.cyan,
  actions: [
    _PageAction(
      icon: Icons.rule_folder_outlined,
      title: 'Roles y permisos',
      subtitle: 'Definición de accesos por perfil.',
      color: Colors.cyan,
      pageBuilder: (_) => const AdminRolesPermissionsPage(),
    ),
    _PageAction(
      icon: Icons.verified_user_outlined,
      title: 'Aprobación de médicos',
      subtitle: 'Documentos, especialidades y activación institucional.',
      color: Colors.indigo,
      pageBuilder: (_) => const AdminDoctorApprovalsPage(),
    ),
    _PageAction(
      icon: Icons.badge_outlined,
      title: 'Cuentas internas',
      subtitle: 'Usuarios, estados y responsables por sede.',
      color: Colors.blue,
      pageBuilder: (_) => const AdminUserManagementPage(),
    ),
  ],
);

Widget buildAdminSecurityPage(User user) => _SimpleInfoPage(
  title: 'Seguridad institucional',
  subtitle: 'Sesiones activas, trazabilidad y permisos del panel interno.',
  accentColor: Colors.red,
  rows: const [
    _InfoLine('Acceso', '2FA disponible'),
    _InfoLine('Sesiones', '3 dispositivos autorizados'),
    _InfoLine('Auditoría', 'Registro de actividad activo'),
    _InfoLine('Permisos', 'Acceso condicionado por rol'),
  ],
);

Widget buildAdminPreferencesPage(User user) => _SimpleInfoPage(
  title: 'Preferencias del panel',
  subtitle: 'Configuración visual y operativa para el equipo interno.',
  accentColor: Colors.deepPurple,
  rows: const [
    _InfoLine('Vista inicial', 'Dashboard administrativo'),
    _InfoLine('Idioma', 'Español'),
    _InfoLine('Alertas', 'Tiempo real'),
    _InfoLine('Modo operativo', 'Institucional'),
  ],
);

Widget buildAdminSupportPage(User user) => const AdminSupportCenterPage();

Widget buildSupportPage({required bool isDoctor, required String userName}) =>
    MessagesPage(
      title: isDoctor ? 'Soporte profesional' : 'Soporte al paciente',
      conversations: demoConversations,
    );

class _ProfileHubPage extends StatelessWidget {
  const _ProfileHubPage({
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.actions,
  });

  final String title;
  final String subtitle;
  final Color accentColor;
  final List<_PageAction> actions;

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
          _HeroBlock(
            title: title,
            subtitle: subtitle,
            accentColor: accentColor,
          ),
          const SizedBox(height: 18),
          ...actions.map(
            (action) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                child: InkWell(
                  borderRadius: BorderRadius.circular(22),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: action.pageBuilder),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: action.color.withValues(alpha: 0.12),
                          child: Icon(action.icon, color: action.color),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                action.title,
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                action.subtitle,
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
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SimpleInfoPage extends StatelessWidget {
  const _SimpleInfoPage({
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.rows,
    this.actions = const [],
  });

  final String title;
  final String subtitle;
  final Color accentColor;
  final List<_InfoLine> rows;
  final List<_PageAction> actions;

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
          _HeroBlock(
            title: title,
            subtitle: subtitle,
            accentColor: accentColor,
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: rows
                  .map(
                    (row) => Padding(
                      padding: EdgeInsets.only(
                        bottom: row == rows.last ? 0 : 10,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 110,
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
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          if (actions.isNotEmpty) ...[
            const SizedBox(height: 18),
            ...actions.map(
              (action) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: FilledButton.tonalIcon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: action.pageBuilder),
                    );
                  },
                  icon: Icon(action.icon),
                  label: Text(action.title, style: GoogleFonts.poppins()),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _HeroBlock extends StatelessWidget {
  const _HeroBlock({
    required this.title,
    required this.subtitle,
    required this.accentColor,
  });

  final String title;
  final String subtitle;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            accentColor.withValues(alpha: 0.95),
            accentColor.withValues(alpha: 0.75),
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
    );
  }
}

class _PageAction {
  const _PageAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.pageBuilder,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final WidgetBuilder pageBuilder;
}

class _InfoLine {
  const _InfoLine(this.label, this.value);

  final String label;
  final String value;
}
