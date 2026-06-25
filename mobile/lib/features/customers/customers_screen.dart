import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/section_card.dart';
import '../../models/tailorflow_models.dart';
import '../../services/tailorflow_repository.dart';
import '../measurements/measurement_form_screen.dart';

class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  State<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final repo = const TailorFlowRepository();
    final customers = repo.customers
        .where(
          (customer) =>
              customer.name.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Customers')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(context, 'Add Customer'),
        icon: const Icon(Icons.person_add_alt_1),
        label: const Text('Add'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 92),
        children: [
          const ScreenHeader(
            title: 'Customer Management',
            subtitle: 'Profiles, measurements, orders, notes, and preferences.',
          ),
          const SizedBox(height: 16),
          TextField(
            onChanged: (value) => setState(() => query = value),
            decoration: const InputDecoration(
              hintText: 'Search customers',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 16),
          ...customers.map(
            (customer) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => CustomerDetailScreen(customer: customer),
                  ),
                ),
                child: SectionCard(
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: AppTheme.royalBlue.withValues(
                          alpha: .12,
                        ),
                        child: Text(customer.name.characters.first),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              customer.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              customer.phone,
                              style: const TextStyle(color: AppTheme.muted),
                            ),
                          ],
                        ),
                      ),
                      PopupMenuButton<String>(
                        onSelected: (value) => _openForm(context, value),
                        itemBuilder: (_) => const [
                          PopupMenuItem(
                            value: 'Edit Customer',
                            child: Text('Edit'),
                          ),
                          PopupMenuItem(
                            value: 'Delete Customer',
                            child: Text('Delete'),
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

  void _openForm(BuildContext context, String title) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => MeasurementFormScreen(title: title)),
    );
  }
}

class CustomerDetailScreen extends StatelessWidget {
  const CustomerDetailScreen({required this.customer, super.key});

  final Customer customer;

  @override
  Widget build(BuildContext context) {
    final repo = const TailorFlowRepository();
    final measurements = repo.measurements
        .where((item) => item.customerId == customer.id)
        .toList();
    final orders = repo.orders
        .where((item) => item.customerId == customer.id)
        .toList();

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(customer.name),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Profile'),
              Tab(text: 'Measurements'),
              Tab(text: 'Orders History'),
              Tab(text: 'Notes'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _ProfileTab(customer: customer),
            _MeasurementTab(measurements: measurements),
            _OrdersHistoryTab(orders: orders),
            _NotesTab(customer: customer),
          ],
        ),
      ),
    );
  }
}

class _ProfileTab extends StatelessWidget {
  const _ProfileTab({required this.customer});

  final Customer customer;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SectionCard(
          child: Column(
            children: [
              _InfoRow(
                icon: Icons.person_outline,
                label: 'Name',
                value: customer.name,
              ),
              _InfoRow(
                icon: Icons.call_outlined,
                label: 'Phone',
                value: customer.phone,
              ),
              _InfoRow(
                icon: Icons.location_on_outlined,
                label: 'Address',
                value: customer.address,
              ),
              _InfoRow(
                icon: Icons.favorite_border,
                label: 'Preferences',
                value: customer.preferences,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MeasurementTab extends StatelessWidget {
  const _MeasurementTab({required this.measurements});

  final List<MeasurementProfile> measurements;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        FilledButton.icon(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) =>
                  const MeasurementFormScreen(title: 'Add Measurement'),
            ),
          ),
          icon: const Icon(Icons.straighten),
          label: const Text('Manual Measurement'),
        ),
        const SizedBox(height: 14),
        ...measurements.map(
          (measurement) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${measurement.category} • ${measurement.dressType}',
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: measurement.values.entries
                        .map(
                          (entry) => Chip(
                            label: Text('${entry.key}: ${entry.value}"'),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Reference images: ${measurement.referenceImages.join(', ')}',
                    style: const TextStyle(color: AppTheme.muted),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.compare_arrows),
                    label: const Text('Compare measurement history'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _OrdersHistoryTab extends StatelessWidget {
  const _OrdersHistoryTab({required this.orders});

  final List<TailorOrder> orders;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: orders
          .map(
            (order) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SectionCard(
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    order.id,
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                  subtitle: Text('${order.dressType} • ${order.status.label}'),
                  trailing: Text('Rs. ${order.amount.toStringAsFixed(0)}'),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _NotesTab extends StatelessWidget {
  const _NotesTab({required this.customer});

  final Customer customer;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SectionCard(
          child: Text(customer.notes, style: const TextStyle(height: 1.5)),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.royalBlue),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(color: AppTheme.muted, fontSize: 12),
                ),
                Text(
                  value,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
