import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/section_card.dart';
import '../../models/tailorflow_models.dart';
import '../../services/tailorflow_repository.dart';
import '../analytics/analytics_screen.dart';
import '../measurements/measurement_form_screen.dart';
import '../notifications/notifications_screen.dart';
import '../orders/order_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    this.title = 'Business Dashboard',
    this.subtitle = 'Today at Blue Stitch Boutique',
    super.key,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final repo = const TailorFlowRepository();
    final orders = repo.orders;

    return Scaffold(
      appBar: AppBar(
        title: const Text('TailorFlow'),
        actions: [
          IconButton(
            icon: const Icon(Icons.analytics_outlined),
            onPressed: () => _open(context, const AnalyticsScreen()),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () => _open(context, const NotificationsScreen()),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          ScreenHeader(title: title, subtitle: subtitle),
          const SizedBox(height: 18),
          GridView.count(
            crossAxisCount: 2,
            childAspectRatio: 1.3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: repo.dashboardMetrics.entries.map((entry) {
              final isRevenue = entry.key.contains('Revenue');
              return _MetricCard(
                title: entry.key,
                value: isRevenue ? 'Rs. ${entry.value}' : '${entry.value}',
                icon: isRevenue ? Icons.payments_outlined : Icons.trending_up,
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          _QuickActions(onOpen: (screen) => _open(context, screen)),
          const SizedBox(height: 18),
          _WorkflowOverview(status: orders.first.status),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Recent Orders',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: AppTheme.ink,
                  ),
                ),
              ),
              TextButton(onPressed: () {}, child: const Text('View all')),
            ],
          ),
          const SizedBox(height: 8),
          ...orders.map(
            (order) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _open(context, OrderDetailScreen(order: order)),
                child: SectionCard(
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: AppTheme.royalBlue.withValues(
                          alpha: .1,
                        ),
                        child: const Icon(
                          Icons.checkroom,
                          color: AppTheme.royalBlue,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              order.customerName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '${order.id} - Due ${order.dueDate.month}/${order.dueDate.day}',
                              style: const TextStyle(
                                color: AppTheme.muted,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      StatusPill(
                        label: order.status.label,
                        color: _statusColor(order.status),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Color _statusColor(OrderStatus status) {
    return switch (status) {
      OrderStatus.ready || OrderStatus.delivered => AppTheme.success,
      OrderStatus.cancelled => AppTheme.danger,
      OrderStatus.pending || OrderStatus.measuring => AppTheme.warning,
      _ => AppTheme.royalBlue,
    };
  }

  static void _open(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: AppTheme.royalBlue),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppTheme.ink,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            title,
            style: const TextStyle(color: AppTheme.muted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions({required this.onOpen});

  final ValueChanged<Widget> onOpen;

  @override
  Widget build(BuildContext context) {
    final actions = [
      (
        Icons.person_add_alt_1_outlined,
        'Add Customer',
        const MeasurementFormScreen(title: 'Add Customer'),
      ),
      (
        Icons.add_box_outlined,
        'Create Order',
        const MeasurementFormScreen(title: 'Create Order'),
      ),
      (
        Icons.straighten_outlined,
        'Add Measurement',
        const MeasurementFormScreen(title: 'Manual Measurement'),
      ),
      (
        Icons.request_quote_outlined,
        'Create Invoice',
        const MeasurementFormScreen(title: 'Create Invoice'),
      ),
    ];

    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Actions',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
          ),
          const SizedBox(height: 14),
          GridView.count(
            crossAxisCount: 2,
            childAspectRatio: 2.9,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: actions
                .map(
                  (action) => FilledButton.tonalIcon(
                    onPressed: () => onOpen(action.$3),
                    icon: Icon(action.$1),
                    label: Text(action.$2, overflow: TextOverflow.ellipsis),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _WorkflowOverview extends StatelessWidget {
  const _WorkflowOverview({required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final stages = OrderStatus.values
        .where((s) => s != OrderStatus.cancelled)
        .toList();
    final activeIndex = stages.indexOf(status);

    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Order Status Overview',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (var i = 0; i < stages.length; i++) ...[
                  Column(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: i <= activeIndex
                              ? AppTheme.royalBlue
                              : const Color(0xFFEFF3F8),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Icon(
                          i <= activeIndex ? Icons.check : Icons.circle,
                          size: 14,
                          color: i <= activeIndex
                              ? Colors.white
                              : AppTheme.muted,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: 78,
                        child: Text(
                          stages[i].label,
                          maxLines: 2,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppTheme.muted,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (i != stages.length - 1)
                    Container(
                      width: 22,
                      height: 2,
                      color: i < activeIndex
                          ? AppTheme.royalBlue
                          : AppTheme.line,
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
