import 'package:flutter/material.dart';

import '../features/analytics/analytics_screen.dart';
import '../features/app_shell/app_shell.dart';
import '../features/customer_portal/customer_portal_screen.dart';
import '../features/measurements/measurement_form_screen.dart';
import '../features/notifications/notifications_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/payments/payments_screen.dart';

class AppRoutes {
  const AppRoutes._();

  static const home = '/';
  static const admin = '/admin';
  static const owner = '/owner';
  static const customer = '/customer';
  static const measurements = '/measurements';
  static const payments = '/payments';
  static const analytics = '/analytics';
  static const notifications = '/notifications';

  static Map<String, WidgetBuilder> routes = {
    home: (_) => const OnboardingScreen(),
    admin: (_) => const AppShell(
      roleName: 'Admin',
      dashboardTitle: 'Admin Control Center',
      dashboardSubtitle:
          'Full operational control across shop users, roles, and orders.',
      profileSubtitle: 'Full system control',
    ),
    owner: (_) => const AppShell(
      roleName: 'Owner',
      dashboardTitle: 'Owner Business Overview',
      dashboardSubtitle:
          'Revenue, order health, customer growth, and staff productivity.',
      profileSubtitle: 'Business owner workspace',
    ),
    customer: (_) => const CustomerPortalScreen(),
    measurements: (_) =>
        const MeasurementFormScreen(title: 'Manual Measurement'),
    payments: (_) => const PaymentsScreen(),
    analytics: (_) => const AnalyticsScreen(),
    notifications: (_) => const NotificationsScreen(),
  };
}
