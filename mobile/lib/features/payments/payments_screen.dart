import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/section_card.dart';
import '../../models/tailorflow_models.dart';
import '../../services/tailorflow_repository.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = const TailorFlowRepository().orders;

    return Scaffold(
      appBar: AppBar(title: const Text('Invoices')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ScreenHeader(
            title: 'Payments & Invoices',
            subtitle: 'Create invoices, track payments, and maintain balances.',
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.request_quote_outlined),
            label: const Text('Create Invoice'),
          ),
          const SizedBox(height: 16),
          ...orders.map(
            (order) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            order.id,
                            style: const TextStyle(fontWeight: FontWeight.w900),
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
                      style: const TextStyle(color: AppTheme.muted),
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: order.amount == 0 ? 0 : order.paid / order.amount,
                      color: order.paymentStatus.color,
                      backgroundColor: AppTheme.line,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Paid Rs. ${order.paid.toStringAsFixed(0)} of Rs. ${order.amount.toStringAsFixed(0)}',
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
