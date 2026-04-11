import 'package:flutter/material.dart';
import 'home_page.dart';
import 'doctor_home_page.dart';
import 'appointments_page.dart';
import 'notifications_page.dart';
import 'profile_page.dart';
import 'doctor_earnings_page.dart';
import 'doctor_patients_page.dart';
import 'admin_pages.dart';
import 'shared_design_pages.dart';
import '../services/auth_service.dart';
import '../models/user.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthService().currentUser;
    final role = user?.role ?? UserRole.paciente;
    final isPatient = role == UserRole.paciente;
    final isDoctor = role == UserRole.medico;
    final isSecretary = role == UserRole.secretario;
    final isAdmin = role == UserRole.admin;

    final List<Widget> pages = isPatient
        ? [
            const HomePage(),
            const AppointmentsPage(),
            const NotificationsPage(),
            const ProfilePage(),
          ]
        : isDoctor
        ? [
            const DoctorHomePage(),
            const DoctorPatientsPage(),
            const DoctorEarningsPage(),
            const ProfilePage(),
          ]
        : isSecretary
        ? [
            const SecretaryDashboardPage(),
            const SecretaryDoctorWorkspacePage(),
            const SecretaryPaymentsPage(),
            const SecretaryMessagesPage(),
            const ProfilePage(),
          ]
        : [
            const AdminDashboardPage(),
            const AdminManagementPage(),
            const AdminReportsPage(),
            const ProfilePage(),
          ];

    final List<BottomNavigationBarItem> navItems = isPatient
        ? const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Inicio',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month_outlined),
              activeIcon: Icon(Icons.calendar_month),
              label: 'Citas',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications_outlined),
              activeIcon: Icon(Icons.notifications),
              label: 'Alertas',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Perfil',
            ),
          ]
        : isDoctor
        ? const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              activeIcon: Icon(Icons.dashboard),
              label: 'Agenda',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.people_outline),
              activeIcon: Icon(Icons.people),
              label: 'Pacientes',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.payments_outlined),
              activeIcon: Icon(Icons.payments),
              label: 'Ingresos',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Perfil',
            ),
          ]
        : isSecretary
        ? const [
            BottomNavigationBarItem(
              icon: Icon(Icons.support_agent_outlined),
              activeIcon: Icon(Icons.support_agent),
              label: 'Recepcion',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.medical_services_outlined),
              activeIcon: Icon(Icons.medical_services),
              label: 'Medico',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.point_of_sale_outlined),
              activeIcon: Icon(Icons.point_of_sale),
              label: 'Cobros',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline),
              activeIcon: Icon(Icons.chat_bubble),
              label: 'Chats',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Perfil',
            ),
          ]
        : const [
            BottomNavigationBarItem(
              icon: Icon(Icons.admin_panel_settings_outlined),
              activeIcon: Icon(Icons.admin_panel_settings),
              label: 'Panel',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.manage_accounts_outlined),
              activeIcon: Icon(Icons.manage_accounts),
              label: 'Gestion',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.query_stats_outlined),
              activeIcon: Icon(Icons.query_stats),
              label: 'Reportes',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Perfil',
            ),
          ];

    return Scaffold(
      backgroundColor: Colors.grey[100], // Background for large screens
      body: Center(
        child: Container(
          constraints: const BoxConstraints(
            maxWidth: 500,
          ), // Mobile-like width on web
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 30,
                offset: const Offset(0, 0),
              ),
            ],
          ),
          child: Scaffold(
            body: IndexedStack(index: _selectedIndex, children: pages),
            bottomNavigationBar: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8.0,
                    vertical: 8.0,
                  ),
                  child: BottomNavigationBar(
                    items: navItems,
                    currentIndex: _selectedIndex,
                    selectedItemColor: isPatient
                        ? Colors.blue[600]
                        : isAdmin || isSecretary
                        ? Colors.blueGrey[800]
                        : Colors.indigo[600],
                    unselectedItemColor: Colors.grey[400],
                    onTap: _onItemTapped,
                    type: BottomNavigationBarType.fixed,
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    selectedFontSize: 12,
                    unselectedFontSize: 12,
                    showUnselectedLabels: true,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
