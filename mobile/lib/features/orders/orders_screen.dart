import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/section_card.dart';
import '../../models/tailorflow_models.dart';
import '../../services/tailorflow_repository.dart';
import '../measurements/measurement_form_screen.dart';
import 'order_detail_screen.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = const TailorFlowRepository().orders;

    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => const MeasurementFormScreen(title: 'Create Order'),
          ),
        ),
        icon: const Icon(Icons.add),
        label: const Text('Order'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 92),
        children: [
          const ScreenHeader(
            title: 'Order Management',
            subtitle: 'Create, assign, track, audit, and deliver work orders.',
          ),
          const SizedBox(height: 16),
          ...orders.map(
            (order) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => OrderDetailScreen(order: order),
                  ),
                ),
                child: SectionCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              order.id,
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          StatusPill(
                            label: order.paymentStatus.label,
                            color: order.paymentStatus.color,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        order.customerName,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      Text(
                        '${order.dressType} • ${order.tailorName}',
                        style: const TextStyle(color: AppTheme.muted),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_month_outlined,
                            color: AppTheme.royalBlue.withValues(alpha: .8),
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Due ${order.dueDate.month}/${order.dueDate.day}/${order.dueDate.year}',
                            ),
                          ),
                          StatusPill(
                            label: order.status.label,
                            color: AppTheme.royalBlue,
                          ),
                        ],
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
}
