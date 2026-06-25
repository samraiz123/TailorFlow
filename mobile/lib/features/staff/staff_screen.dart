import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/section_card.dart';
import '../../models/tailorflow_models.dart';
import '../../services/tailorflow_repository.dart';

class StaffScreen extends StatelessWidget {
  const StaffScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final staff = const TailorFlowRepository().staff;

    return Scaffold(
      appBar: AppBar(title: const Text('Staff')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.badge_outlined),
        label: const Text('Employee'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 92),
        children: [
          const ScreenHeader(
            title: 'Staff Management',
            subtitle: 'Roles, assignments, workload, and performance tracking.',
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: UserRole.values
                .map((role) => Chip(label: Text(role.label)))
                .toList(),
          ),
          const SizedBox(height: 16),
          ...staff.map(
            (member) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SectionCard(
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: AppTheme.royalBlue.withValues(
                            alpha: .12,
                          ),
                          child: Text(member.name.characters.first),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                member.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              Text(
                                member.role.label,
                                style: const TextStyle(color: AppTheme.muted),
                              ),
                            ],
                          ),
                        ),
                        StatusPill(
                          label: '${member.activeOrders} active',
                          color: AppTheme.royalBlue,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        _StaffStat(
                          label: 'Completed',
                          value: '${member.completedOrders}',
                        ),
                        _StaffStat(
                          label: 'Rating',
                          value: member.rating.toStringAsFixed(1),
                        ),
                        _StaffStat(
                          label: 'Workload',
                          value: member.activeOrders > 6 ? 'High' : 'Normal',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StaffStat extends StatelessWidget {
  const _StaffStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
          ),
          Text(
            label,
            style: const TextStyle(color: AppTheme.muted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
