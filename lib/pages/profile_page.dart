import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/mock_data.dart';
import '../models/doctor.dart';
import '../models/user.dart';
import '../routes/app_router.dart';
import '../services/auth_service.dart';
import 'profile_detail_pages.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final user = authService.currentUser ?? _fallbackUser();
    final doctorProfile = _resolveDoctorProfile(user);
    final role = user.role;
    final isDoctor = role == UserRole.medico;
    final isAdmin = role == UserRole.admin || role == UserRole.secretario;
    final accentColor = isDoctor
        ? Colors.indigo
        : isAdmin
        ? Colors.blueGrey
        : Colors.blue;

    final sections = isAdmin
        ? _buildAdminSections(user)
        : isDoctor
        ? _buildDoctorSections(user, doctorProfile)
        : _buildPatientSections(user);

    final stats = isAdmin
        ? _buildAdminStats(user)
        : isDoctor
        ? _buildDoctorStats(doctorProfile)
        : _buildPatientStats(user);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _ProfileHeader(
              user: user,
              doctor: doctorProfile,
              accentColor: accentColor,
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Row(
                children: stats
                    .map(
                      (stat) => Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: stat == stats.last ? 0 : 12,
                          ),
                          child: _ProfileStatCard(
                            stat: stat,
                            accentColor: accentColor,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                ...sections.map(
                  (section) => Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: _ProfileMenuSectionCard(
                      title: section.title,
                      subtitle: section.subtitle,
                      items: section.items,
                    ),
                  ),
                ),
                _ProfileLogoutCard(
                  onLogout: () async {
                    await authService.logout();
                    if (context.mounted) {
                      AppRouter.goToLogin(context);
                    }
                  },
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  User _fallbackUser() {
    return User(
      id: 'preview-user',
      name: 'Paciente Demo',
      email: 'demo@medicitas.app',
      phone: '809-555-0000',
      role: UserRole.paciente,
      cedula: '001-0000000-0',
    );
  }

  Doctor? _resolveDoctorProfile(User user) {
    if (user.assignedDoctorId != null) {
      for (final doctor in mockDoctors) {
        if (doctor.id == user.assignedDoctorId) {
          return doctor;
        }
      }
    }

    for (final doctor in mockDoctors) {
      if (doctor.name.toLowerCase() == user.name.toLowerCase()) {
        return doctor;
      }
    }

    return null;
  }

  List<_ProfileStatData> _buildPatientStats(User user) {
    return const [
      _ProfileStatData(
        value: '3',
        label: 'Proximas citas',
        icon: Icons.calendar_month,
      ),
      _ProfileStatData(
        value: '2',
        label: 'Resultados nuevos',
        icon: Icons.description_outlined,
      ),
      _ProfileStatData(
        value: '1',
        label: 'Seguro activo',
        icon: Icons.health_and_safety_outlined,
      ),
    ];
  }

  List<_ProfileStatData> _buildDoctorStats(Doctor? doctor) {
    return [
      const _ProfileStatData(
        value: '12',
        label: 'Pacientes hoy',
        icon: Icons.groups_2_outlined,
      ),
      _ProfileStatData(
        value: doctor?.rating.toStringAsFixed(1) ?? '4.8',
        label: 'Calificacion',
        icon: Icons.star_outline,
      ),
      const _ProfileStatData(
        value: 'RD\$ 18k',
        label: 'Cobros de la semana',
        icon: Icons.account_balance_wallet_outlined,
      ),
    ];
  }

  List<_ProfileStatData> _buildAdminStats(User user) {
    final isSecretary = user.role == UserRole.secretario;

    return [
      _ProfileStatData(
        value: isSecretary ? '36' : '3',
        label: isSecretary ? 'Check-ins hoy' : 'Sedes activas',
        icon: isSecretary
            ? Icons.fact_check_outlined
            : Icons.apartment_outlined,
      ),
      const _ProfileStatData(
        value: '84',
        label: 'Medicos habilitados',
        icon: Icons.badge_outlined,
      ),
      _ProfileStatData(
        value: isSecretary ? '7' : '12',
        label: isSecretary ? 'Pagos por validar' : 'Alertas internas',
        icon: isSecretary
            ? Icons.payments_outlined
            : Icons.notifications_active_outlined,
      ),
    ];
  }

  List<_ProfileSectionData> _buildPatientSections(User user) {
    return [
      _ProfileSectionData(
        title: 'Cuenta',
        subtitle: 'Datos personales y acceso a tu cuenta.',
        items: [
          _ProfileMenuItemData(
            icon: Icons.badge_outlined,
            title: 'Datos personales',
            subtitle: 'Nombre, contacto, emergencia y documentos.',
            accentColor: Colors.blue,
            pageBuilder: (_) => buildPatientPersonalInfoPage(user),
          ),
          _ProfileMenuItemData(
            icon: Icons.lock_outline,
            title: 'Privacidad y seguridad',
            subtitle: 'Sesiones activas, permisos y proteccion de tu cuenta.',
            accentColor: Colors.teal,
            pageBuilder: (_) => buildPatientPrivacyPage(user),
          ),
        ],
      ),
      _ProfileSectionData(
        title: 'Salud y pagos',
        subtitle: 'Todo lo que el paciente suele consultar con frecuencia.',
        items: [
          _ProfileMenuItemData(
            icon: Icons.medical_information_outlined,
            title: 'Historial medico',
            subtitle: 'Alergias, medicaciones, visitas recientes y archivos.',
            accentColor: Colors.red,
            pageBuilder: (_) => buildPatientMedicalHistoryPage(user),
          ),
          _ProfileMenuItemData(
            icon: Icons.credit_card_outlined,
            title: 'Seguros y pagos',
            subtitle: 'ARS, tarjetas guardadas y preferencias de facturacion.',
            accentColor: Colors.orange,
            pageBuilder: (_) => buildPatientInsuranceAndPaymentsPage(user),
          ),
        ],
      ),
      _ProfileSectionData(
        title: 'Preferencias',
        subtitle: 'Personaliza recordatorios, experiencia y soporte.',
        items: [
          _ProfileMenuItemData(
            icon: Icons.notifications_active_outlined,
            title: 'Notificaciones y recordatorios',
            subtitle:
                'Alertas de citas, resultados y seguimiento post consulta.',
            accentColor: Colors.indigo,
            pageBuilder: (_) => buildPatientNotificationsPage(),
          ),
          _ProfileMenuItemData(
            icon: Icons.tune_outlined,
            title: 'Preferencias de la app',
            subtitle: 'Idioma, accesibilidad, pantalla inicial y experiencia.',
            accentColor: Colors.purple,
            pageBuilder: (_) => buildPatientPreferencesPage(),
          ),
          _ProfileMenuItemData(
            icon: Icons.support_agent_outlined,
            title: 'Ayuda y soporte',
            subtitle:
                'Canales de ayuda, contacto rapido y preguntas frecuentes.',
            accentColor: Colors.green,
            pageBuilder: (_) =>
                buildSupportPage(isDoctor: false, userName: user.name),
          ),
        ],
      ),
    ];
  }

  List<_ProfileSectionData> _buildDoctorSections(User user, Doctor? doctor) {
    return [
      _ProfileSectionData(
        title: 'Perfil profesional',
        subtitle: 'Como te presentas dentro de la plataforma.',
        items: [
          _ProfileMenuItemData(
            icon: Icons.workspace_premium_outlined,
            title: 'Perfil profesional',
            subtitle:
                'Especialidad, biografia, servicios, tarifas y experiencia.',
            accentColor: Colors.indigo,
            pageBuilder: (_) =>
                buildDoctorProfessionalProfilePage(user, doctor),
          ),
          _ProfileMenuItemData(
            icon: Icons.local_hospital_outlined,
            title: 'Consultorio y atencion',
            subtitle:
                'Centros medicos, aseguradoras y modalidades de consulta.',
            accentColor: Colors.blueGrey,
            pageBuilder: (_) => buildDoctorClinicSettingsPage(user, doctor),
          ),
        ],
      ),
      _ProfileSectionData(
        title: 'Operacion diaria',
        subtitle: 'Configuraciones clave para trabajar mejor.',
        items: [
          _ProfileMenuItemData(
            icon: Icons.event_available_outlined,
            title: 'Agenda y disponibilidad',
            subtitle: 'Bloques horarios, pausas, duracion y tiempos buffer.',
            accentColor: Colors.deepPurple,
            pageBuilder: (_) => buildDoctorAvailabilityPage(user, doctor),
          ),
          _ProfileMenuItemData(
            icon: Icons.folder_shared_outlined,
            title: 'Documentos y verificacion',
            subtitle: 'Exequatur, licencias, certificaciones y estado legal.',
            accentColor: Colors.teal,
            pageBuilder: (_) => buildDoctorDocumentsPage(user, doctor),
          ),
          _ProfileMenuItemData(
            icon: Icons.payments_outlined,
            title: 'Ingresos y cobros',
            subtitle:
                'Cuenta bancaria, facturacion y desglose visual de pagos.',
            accentColor: Colors.green,
            pageBuilder: (_) => buildDoctorEarningsSettingsPage(user, doctor),
          ),
        ],
      ),
      _ProfileSectionData(
        title: 'Preferencias',
        subtitle: 'Alertas, privacidad y experiencia dentro de la app.',
        items: [
          _ProfileMenuItemData(
            icon: Icons.notifications_none_outlined,
            title: 'Notificaciones del consultorio',
            subtitle:
                'Reservas nuevas, cancelaciones, pagos y resumenes diarios.',
            accentColor: Colors.orange,
            pageBuilder: (_) => buildDoctorNotificationsPage(),
          ),
          _ProfileMenuItemData(
            icon: Icons.shield_outlined,
            title: 'Privacidad y seguridad',
            subtitle:
                'Datos visibles, autenticacion y dispositivos conectados.',
            accentColor: Colors.red,
            pageBuilder: (_) => buildDoctorPrivacyPage(user),
          ),
          _ProfileMenuItemData(
            icon: Icons.settings_suggest_outlined,
            title: 'Preferencias de la app',
            subtitle:
                'Vista inicial, atajos, idioma y configuracion del panel.',
            accentColor: Colors.cyan,
            pageBuilder: (_) => buildDoctorPreferencesPage(),
          ),
          _ProfileMenuItemData(
            icon: Icons.support_agent_outlined,
            title: 'Ayuda y soporte',
            subtitle:
                'Onboarding, soporte premium y recursos para profesionales.',
            accentColor: Colors.lightGreen,
            pageBuilder: (_) =>
                buildSupportPage(isDoctor: true, userName: user.name),
          ),
        ],
      ),
    ];
  }

  List<_ProfileSectionData> _buildAdminSections(User user) {
    final isSecretary = user.role == UserRole.secretario;

    return [
      _ProfileSectionData(
        title: isSecretary ? 'Operacion y cuenta' : 'Cuenta institucional',
        subtitle: isSecretary
            ? 'Datos del equipo operativo y herramientas de recepcion.'
            : 'Datos del administrador y acceso principal del hospital.',
        items: [
          _ProfileMenuItemData(
            icon: Icons.admin_panel_settings_outlined,
            title: isSecretary ? 'Perfil operativo' : 'Perfil administrativo',
            subtitle: isSecretary
                ? 'Identidad del equipo, sede asignada y rol actual.'
                : 'Responsable institucional, correo, contacto y alcance.',
            accentColor: Colors.blueGrey,
            pageBuilder: (_) => buildAdminAccountPage(user),
          ),
          _ProfileMenuItemData(
            icon: Icons.shield_outlined,
            title: 'Privacidad y seguridad',
            subtitle:
                'Permisos internos, sesiones activas y trazabilidad de acceso.',
            accentColor: Colors.red,
            pageBuilder: (_) => buildAdminSecurityPage(user),
          ),
        ],
      ),
      _ProfileSectionData(
        title: 'Control institucional',
        subtitle: isSecretary
            ? 'Operacion diaria, check-in y soporte de recepcion.'
            : 'Usuarios, sedes, verificaciones, pagos y control interno.',
        items: [
          _ProfileMenuItemData(
            icon: Icons.dashboard_customize_outlined,
            title: isSecretary ? 'Operacion clinica' : 'Panel administrativo',
            subtitle: isSecretary
                ? 'Check-in, asistencia, soporte y operacion del dia.'
                : 'Usuarios, aprobaciones, sedes y modulos clave.',
            accentColor: Colors.indigo,
            pageBuilder: (_) => buildAdminOperationsPage(user),
          ),
          _ProfileMenuItemData(
            icon: Icons.query_stats_outlined,
            title: 'Reportes y supervision',
            subtitle:
                'Indicadores, ocupacion, facturacion y decisiones operativas.',
            accentColor: Colors.green,
            pageBuilder: (_) => buildAdminReportsHubPage(user),
          ),
          _ProfileMenuItemData(
            icon: Icons.rule_folder_outlined,
            title: 'Gobernanza y permisos',
            subtitle:
                'Roles internos, validaciones y politicas de acceso por perfil.',
            accentColor: Colors.cyan,
            pageBuilder: (_) => buildAdminGovernancePage(user),
          ),
        ],
      ),
      _ProfileSectionData(
        title: 'Preferencias',
        subtitle: 'Configuracion del panel y canales de soporte.',
        items: [
          _ProfileMenuItemData(
            icon: Icons.settings_suggest_outlined,
            title: 'Preferencias del panel',
            subtitle:
                'Vista inicial, accesos rapidos, idioma y flujo institucional.',
            accentColor: Colors.deepPurple,
            pageBuilder: (_) => buildAdminPreferencesPage(user),
          ),
          _ProfileMenuItemData(
            icon: Icons.support_agent_outlined,
            title: 'Soporte interno',
            subtitle:
                'Mensajes, tickets y escalamiento entre areas de la clinica.',
            accentColor: Colors.lightGreen,
            pageBuilder: (_) => buildAdminSupportPage(user),
          ),
        ],
      ),
    ];
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({
    required this.user,
    required this.doctor,
    required this.accentColor,
  });

  final User user;
  final Doctor? doctor;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final isDoctor = user.role == UserRole.medico;
    final isAdmin =
        user.role == UserRole.admin || user.role == UserRole.secretario;
    final isSecretary = user.role == UserRole.secretario;
    final headerImage =
        user.photo ??
        doctor?.photo ??
        'https://i.pravatar.cc/300?u=${user.email}';

    final roleLabel = isDoctor
        ? 'Medico'
        : isSecretary
        ? 'Secretaria'
        : isAdmin
        ? 'Administracion'
        : 'Paciente';

    final subtitle = isDoctor
        ? '${doctor?.specialty ?? 'Especialista'} · ${doctor?.medicalCenter ?? 'Consulta privada'}'
        : isSecretary
        ? 'Operacion clinica · ${user.phone}'
        : isAdmin
        ? 'Administracion hospitalaria · ${user.phone}'
        : 'Paciente activo · ${user.phone}';

    final roleIcon = isDoctor
        ? Icons.medical_services_outlined
        : isAdmin
        ? Icons.admin_panel_settings_outlined
        : Icons.favorite_outline;

    final verificationLabel = isDoctor
        ? 'Perfil verificado'
        : isAdmin
        ? 'Acceso institucional'
        : 'Seguro al dia';

    final activityLabel = isDoctor
        ? 'Consulta hibrida'
        : isSecretary
        ? 'Check-in activo'
        : isAdmin
        ? 'Reportes live'
        : 'Recordatorios ON';

    final activityIcon = isDoctor
        ? Icons.video_call_outlined
        : isAdmin
        ? Icons.analytics_outlined
        : Icons.notifications_active_outlined;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accentColor.withValues(alpha: 0.95),
            accentColor.withBlue(
              ((accentColor.b * 255).round() + 35).clamp(0, 255),
            ),
          ],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Mi perfil',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.more_horiz, color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 38,
                  backgroundColor: Colors.white,
                  backgroundImage: NetworkImage(headerImage),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.name,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _HeaderBadge(label: roleLabel, icon: roleIcon),
                          _HeaderBadge(
                            label: verificationLabel,
                            icon: Icons.verified_outlined,
                          ),
                          _HeaderBadge(
                            label: activityLabel,
                            icon: activityIcon,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _HeaderInfoItem(
                      icon: Icons.email_outlined,
                      label: 'Correo',
                      value: user.email,
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 44,
                    color: Colors.white.withValues(alpha: 0.2),
                  ),
                  Expanded(
                    child: _HeaderInfoItem(
                      icon: Icons.phone_outlined,
                      label: 'Telefono',
                      value: user.phone,
                    ),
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

class _HeaderBadge extends StatelessWidget {
  const _HeaderBadge({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderInfoItem extends StatelessWidget {
  const _HeaderInfoItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.white.withValues(alpha: 0.9), size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    color: Colors.white70,
                    fontSize: 11,
                  ),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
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

class _ProfileStatCard extends StatelessWidget {
  const _ProfileStatCard({required this.stat, required this.accentColor});

  final _ProfileStatData stat;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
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
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(stat.icon, color: accentColor, size: 20),
          ),
          const SizedBox(height: 16),
          Text(
            stat.value,
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.grey[900],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            stat.label,
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}

class _ProfileMenuSectionCard extends StatelessWidget {
  const _ProfileMenuSectionCard({
    required this.title,
    required this.subtitle,
    required this.items,
  });

  final String title;
  final String subtitle;
  final List<_ProfileMenuItemData> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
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
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[900],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[600]),
          ),
          const SizedBox(height: 14),
          ...items.asMap().entries.map((entry) {
            final isLast = entry.key == items.length - 1;
            return Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 10),
              child: _ProfileMenuTile(item: entry.value),
            );
          }),
        ],
      ),
    );
  }
}

class _ProfileMenuTile extends StatelessWidget {
  const _ProfileMenuTile({required this.item});

  final _ProfileMenuItemData item;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.grey[50],
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: item.pageBuilder));
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: item.accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(item.icon, color: item.accentColor),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[900],
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.subtitle,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Icon(
                Icons.chevron_right_rounded,
                color: Colors.grey[400],
                size: 28,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileLogoutCard extends StatelessWidget {
  const _ProfileLogoutCard({required this.onLogout});

  final Future<void> Function() onLogout;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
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
            'Sesion',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[900],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Puedes cerrar sesion cuando quieras. La navegacion del diseno se mantiene separada del resto de modulos.',
            style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[600]),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onLogout,
              icon: const Icon(Icons.logout),
              label: Text(
                'Cerrar sesion',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red[600],
                side: BorderSide(color: Colors.red[200]!),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileSectionData {
  const _ProfileSectionData({
    required this.title,
    required this.subtitle,
    required this.items,
  });

  final String title;
  final String subtitle;
  final List<_ProfileMenuItemData> items;
}

class _ProfileMenuItemData {
  const _ProfileMenuItemData({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.pageBuilder,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color accentColor;
  final WidgetBuilder pageBuilder;
}

class _ProfileStatData {
  const _ProfileStatData({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;
}
