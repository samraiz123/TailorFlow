import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/section_card.dart';
import '../../models/tailorflow_models.dart';
import '../../services/tailorflow_repository.dart';

class CustomerPortalScreen extends StatelessWidget {
  const CustomerPortalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = const TailorFlowRepository();
    final customer = repo.customers.first;
    final orders = repo.orders
        .where((order) => order.customerId == customer.id)
        .toList();
    final measurements = repo.measurements
        .where((measurement) => measurement.customerId == customer.id)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Customer Portal')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          SectionCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: AppTheme.royalBlue.withValues(alpha: .1),
                  child: Text(
                    customer.name.characters.first,
                    style: const TextStyle(
                      color: AppTheme.royalBlue,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        customer.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        customer.phone,
                        style: const TextStyle(color: AppTheme.muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const ScreenHeader(
            title: 'My Tailoring',
            subtitle: 'Orders, measurements, invoices, and delivery updates.',
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _CustomerMetric(
                  label: 'Active Orders',
                  value: '${orders.length}',
                  icon: Icons.receipt_long_outlined,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _CustomerMetric(
                  label: 'Measurements',
                  value: '${measurements.length}',
                  icon: Icons.straighten,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Order Tracking',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
                ),
                const SizedBox(height: 10),
                ...orders.map(
                  (order) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      Icons.local_shipping_outlined,
                      color: AppTheme.royalBlue,
                    ),
                    title: Text(
                      order.id,
                      style: const TextStyle(fontWeight: FontWeight.w900),
                    ),
                    subtitle: Text(
                      '${order.dressType} - ${order.status.label}',
                    ),
                    trailing: Text(
                      'Rs. ${order.balance.toStringAsFixed(0)}',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Saved Measurements',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
                ),
                const SizedBox(height: 10),
                ...measurements.map(
                  (measurement) => Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: measurement.values.entries
                        .take(6)
                        .map(
                          (entry) => Chip(
                            label: Text('${entry.key}: ${entry.value}"'),
                          ),
                        )
                        .toList(),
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

class _CustomerMetric extends StatelessWidget {
  const _CustomerMetric({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.royalBlue),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 26),
          ),
          Text(label, style: const TextStyle(color: AppTheme.muted)),
        ],
      ),
    );
  }
}
