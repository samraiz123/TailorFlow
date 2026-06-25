import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/section_card.dart';
import '../../models/tailorflow_models.dart';
import '../payments/payments_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    this.roleName = 'Admin',
    this.profileSubtitle = 'Full control',
    super.key,
  });

  final String roleName;
  final String profileSubtitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          SectionCard(
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundColor: Color(0xFFEFF6FF),
                  child: Icon(
                    Icons.storefront,
                    color: AppTheme.royalBlue,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Blue Stitch Boutique',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$roleName - $profileSubtitle',
                        style: const TextStyle(color: AppTheme.muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SettingsGroup(
            title: 'Operations',
            children: [
              _SettingsTile(
                icon: Icons.request_quote_outlined,
                title: 'Payments & Invoices',
                subtitle: 'Paid, partially paid, and unpaid records',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const PaymentsScreen()),
                ),
              ),
              _SettingsTile(
                icon: Icons.admin_panel_settings_outlined,
                title: 'User Role Management',
                subtitle: UserRole.values.map((role) => role.label).join(', '),
              ),
              const _SettingsTile(
                icon: Icons.store_mall_directory_outlined,
                title: 'Shop Profile Settings',
                subtitle: 'Business name, branches, contact details',
              ),
            ],
          ),
          const SizedBox(height: 16),
          const _SettingsGroup(
            title: 'System',
            children: [
              _SettingsTile(
                icon: Icons.security_outlined,
                title: 'Security Settings',
                subtitle: 'PIN, staff permissions, and session controls',
              ),
              _SettingsTile(
                icon: Icons.tune_outlined,
                title: 'System Preferences',
                subtitle: 'Currency, reminders, invoice numbering',
              ),
              _SettingsTile(
                icon: Icons.logout,
                title: 'Logout',
                subtitle: 'End current session',
                danger: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
          ),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.danger = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final color = danger ? AppTheme.danger : AppTheme.royalBlue;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: onTap,
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w800,
          color: danger ? AppTheme.danger : AppTheme.ink,
        ),
      ),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
