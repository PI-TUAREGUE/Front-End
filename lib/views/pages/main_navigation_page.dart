import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';
import '../../viewmodels/auth_viewmodel.dart';
import 'agenda_page.dart';
import 'employees_page.dart';
import 'profile_page.dart';
import 'services_page.dart';

class MainNavigationPage extends StatefulWidget {
  final int initialIndex;

  const MainNavigationPage({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  final AuthViewModel _authViewModel = AuthViewModel();
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _authViewModel.loadAdminRole();
  }

  @override
  void dispose() {
    _authViewModel.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isDark = context.isDarkTheme;

    return ListenableBuilder(
      listenable: _authViewModel,
      builder: (context, _) {
        final isAdmin = _authViewModel.isAdmin;

        final pages = <Widget>[
          const AgendaPage(),
          const ServicesPage(),
          if (isAdmin) const EmployeesPage(),
          const ProfilePage(),
        ];

        final navItems = <BottomNavigationBarItem>[
          const BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_outlined),
            label: 'Agenda',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.build_outlined),
            label: 'Serviços',
          ),
          if (isAdmin)
            const BottomNavigationBarItem(
              icon: Icon(Icons.people_outline),
              label: 'Colaboradores',
            ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.badge_outlined),
            label: 'Perfil',
          ),
        ];

        final safeIndex = _currentIndex.clamp(0, pages.length - 1);

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
          child: Scaffold(
            backgroundColor: colors.background,
            body: pages[safeIndex],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: safeIndex,
              onTap: _onTabTapped,
              type: BottomNavigationBarType.fixed,
              backgroundColor: colors.surface,
              selectedItemColor: colors.primaryAccent,
              unselectedItemColor: colors.textMuted,
              items: navItems,
            ),
          ),
        );
      },
    );
  }
}
