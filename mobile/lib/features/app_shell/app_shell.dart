import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../features/customers/customers_screen.dart';
import '../../features/dashboard/dashboard_screen.dart';
import '../../features/orders/orders_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/staff/staff_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({
    required this.roleName,
    required this.dashboardTitle,
    required this.dashboardSubtitle,
    required this.profileSubtitle,
    super.key,
  });

  final String roleName;
  final String dashboardTitle;
  final String dashboardSubtitle;
  final String profileSubtitle;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      DashboardScreen(
        title: widget.dashboardTitle,
        subtitle: widget.dashboardSubtitle,
      ),
      const CustomersScreen(),
      const OrdersScreen(),
      const StaffScreen(),
      ProfileScreen(
        roleName: widget.roleName,
        profileSubtitle: widget.profileSubtitle,
      ),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 260),
        child: screens[_index],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        height: 72,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: AppTheme.royalBlue),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people, color: AppTheme.royalBlue),
            label: 'Customers',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long, color: AppTheme.royalBlue),
            label: 'Orders',
          ),
          NavigationDestination(
            icon: Icon(Icons.badge_outlined),
            selectedIcon: Icon(Icons.badge, color: AppTheme.royalBlue),
            label: 'Staff',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: AppTheme.royalBlue),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
