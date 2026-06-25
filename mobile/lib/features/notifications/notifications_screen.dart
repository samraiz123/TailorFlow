import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/section_card.dart';
import '../../services/tailorflow_repository.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = const TailorFlowRepository().notifications;

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ScreenHeader(
            title: 'Real-Time Alerts',
            subtitle: 'Orders, payments, delivery alerts, and assignments.',
          ),
          const SizedBox(height: 16),
          ...notifications.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SectionCard(
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.royalBlue.withValues(alpha: .12),
                    child: Icon(item.icon, color: AppTheme.royalBlue),
                  ),
                  title: Text(
                    item.title,
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                  subtitle: Text(item.body),
                  trailing: Text(
                    item.time,
                    style: const TextStyle(color: AppTheme.muted),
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
