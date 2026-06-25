import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/section_card.dart';
import '../../models/tailorflow_models.dart';
import '../../services/tailorflow_repository.dart';

class CustomerPortalScreen extends StatefulWidget {
  const CustomerPortalScreen({super.key});

  @override
  State<CustomerPortalScreen> createState() => _CustomerPortalScreenState();
}

class _CustomerPortalScreenState extends State<CustomerPortalScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final repo = const TailorFlowRepository();
    final screens = [
      _CustomerHome(repo: repo),
      _CustomerListPage(
        title: 'My Orders',
        subtitle: 'Track every order from cutting to delivery.',
        icon: Icons.receipt_long_outlined,
        children: repo.orders
            .map((order) => _CompactOrderTile(order: order))
            .toList(),
      ),
      _CustomerListPage(
        title: 'Measurements',
        subtitle: 'Your saved tailoring profile and fit details.',
        icon: Icons.straighten,
        children: repo.measurements
            .expand(
              (profile) => profile.values.entries
                  .take(8)
                  .map(
                    (entry) => _MeasurementTile(
                      label: entry.key,
                      value: '${entry.value}"',
                    ),
                  ),
            )
            .toList(),
      ),
      _CustomerListPage(
        title: 'Notifications',
        subtitle: 'Order updates, reminders, and delivery alerts.',
        icon: Icons.notifications_none_rounded,
        children: repo.notifications
            .map(
              (item) => _NotificationTile(
                icon: item.icon,
                title: item.title,
                body: item.body,
                time: item.time,
              ),
            )
            .toList(),
      ),
      const _CustomerProfilePage(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        switchInCurve: Curves.easeOutCubic,
        child: screens[_index],
      ),
      bottomNavigationBar: _FloatingCustomerNav(
        selectedIndex: _index,
        onSelected: (value) => setState(() => _index = value),
      ),
    );
  }
}

class _CustomerHome extends StatelessWidget {
  const _CustomerHome({required this.repo});

  final TailorFlowRepository repo;

  @override
  Widget build(BuildContext context) {
    final orders = repo.orders;
    final measurements = repo.measurements.first.values;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 18 * (1 - value)),
            child: child,
          ),
        );
      },
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 104),
          children: [
            const _CustomerHeader(),
            const SizedBox(height: 22),
            const _CustomerHeroCard(),
            const SizedBox(height: 24),
            const _SectionTitle(title: 'Quick Actions'),
            const SizedBox(height: 12),
            const SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _ActionCard(
                    icon: Icons.add_shopping_cart_outlined,
                    label: 'New Order',
                  ),
                  _ActionCard(
                    icon: Icons.inventory_2_outlined,
                    label: 'My Orders',
                  ),
                  _ActionCard(icon: Icons.straighten, label: 'Measurements'),
                  _ActionCard(
                    icon: Icons.style_outlined,
                    label: 'Design Gallery',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const _SectionTitle(title: 'Current Orders', action: 'See all'),
            const SizedBox(height: 12),
            SizedBox(
              height: 236,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: orders.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  return _OrderProgressCard(order: orders[index]);
                },
              ),
            ),
            const SizedBox(height: 24),
            _MeasurementSummary(values: measurements),
            const SizedBox(height: 24),
            const _SectionTitle(title: 'Saved Designs', action: 'Gallery'),
            const SizedBox(height: 12),
            const _SavedDesignsGrid(),
            const SizedBox(height: 24),
            const _SectionTitle(title: 'Recent Activity'),
            const SizedBox(height: 12),
            const _ActivityTimeline(),
          ],
        ),
      ),
    );
  }
}

class _CustomerHeader extends StatelessWidget {
  const _CustomerHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good Morning, Ahmed 👋',
                style: TextStyle(
                  color: AppTheme.navy,
                  fontSize: 24,
                  height: 1.1,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Track your tailoring orders and measurements',
                style: TextStyle(color: AppTheme.muted, fontSize: 13),
              ),
            ],
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            _HeaderIconButton(icon: Icons.notifications_none_rounded),
            Positioned(
              right: 8,
              top: 8,
              child: Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: AppTheme.danger,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 10),
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: AppTheme.royalBlue,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppTheme.royalBlue.withValues(alpha: .24),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Center(
            child: Text(
              'A',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 18,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .82),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white),
        boxShadow: [
          BoxShadow(
            color: AppTheme.navy.withValues(alpha: .07),
            blurRadius: 18,
            offset: const Offset(0, 9),
          ),
        ],
      ),
      child: Icon(icon, color: AppTheme.navy),
    );
  }
}

class _CustomerHeroCard extends StatelessWidget {
  const _CustomerHeroCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2563EB), Color(0xFF3B82F6), Color(0xFF60A5FA)],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppTheme.royalBlue.withValues(alpha: .28),
            blurRadius: 34,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -12,
            top: -8,
            child: Icon(
              Icons.checkroom,
              size: 108,
              color: Colors.white.withValues(alpha: .12),
            ),
          ),
          Positioned(
            right: 18,
            bottom: 6,
            child: Icon(
              Icons.content_cut,
              size: 42,
              color: Colors.white.withValues(alpha: .22),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your tailoring at a glance',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Live progress across orders, fits, and designs',
                style: TextStyle(color: Colors.white.withValues(alpha: .82)),
              ),
              const SizedBox(height: 22),
              const Row(
                children: [
                  _HeroMetric(value: '3', label: 'Active Orders'),
                  SizedBox(width: 10),
                  _HeroMetric(value: '15', label: 'Completed'),
                  SizedBox(width: 10),
                  _HeroMetric(value: '7', label: 'Measurements'),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroMetric extends StatelessWidget {
  const _HeroMetric({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: .16),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: .24)),
          ),
          child: Column(
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 22,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: .86),
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, this.action});

  final String title;
  final String? action;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: AppTheme.navy,
              fontSize: 19,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        if (action != null)
          Text(
            action!,
            style: const TextStyle(
              color: AppTheme.royalBlue,
              fontWeight: FontWeight.w800,
            ),
          ),
      ],
    );
  }
}

class _ActionCard extends StatefulWidget {
  const _ActionCard({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  State<_ActionCard> createState() => _ActionCardState();
}

class _ActionCardState extends State<_ActionCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) => setState(() => _pressed = false),
        child: AnimatedScale(
          scale: _pressed ? .95 : 1,
          duration: const Duration(milliseconds: 130),
          curve: Curves.easeOut,
          child: Container(
            width: 104,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: const Color(0xFFEAF0F7)),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.navy.withValues(alpha: .06),
                  blurRadius: 22,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppTheme.royalBlue.withValues(alpha: .1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(widget.icon, color: AppTheme.royalBlue),
                ),
                const SizedBox(height: 10),
                Text(
                  widget.label,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppTheme.navy,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OrderProgressCard extends StatelessWidget {
  const _OrderProgressCard({required this.order});

  final TailorOrder order;

  @override
  Widget build(BuildContext context) {
    final color = _orderStatusColor(order.status);
    final progress = _orderProgress(order.status);

    return Container(
      width: 260,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFEAF0F7)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.navy.withValues(alpha: .07),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Order #${order.id.replaceAll('ORD-', 'TF')}',
                  style: const TextStyle(
                    color: AppTheme.navy,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
              ),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: .12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    order.status.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w900,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            order.dressType,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppTheme.navy,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Delivery: ${_formatDelivery(order.dueDate)}',
            style: const TextStyle(color: AppTheme.muted, fontSize: 13),
          ),
          const Spacer(),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: progress),
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: value,
                  minHeight: 8,
                  color: color,
                  backgroundColor: const Color(0xFFEFF4FA),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.local_shipping_outlined, size: 16, color: color),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Status: ${order.status.label}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppTheme.navy,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MeasurementSummary extends StatelessWidget {
  const _MeasurementSummary({required this.values});

  final Map<String, double> values;

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Chest', values['Chest'] ?? 0),
      ('Waist', values['Waist'] ?? 0),
      ('Shoulder', values['Shoulder Width'] ?? 0),
      ('Sleeve Length', values['Sleeve Length'] ?? 0),
    ];

    return SectionCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionTitle(title: 'My Measurements'),
          const SizedBox(height: 14),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 2.15,
            children: items
                .map(
                  (item) => Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: AppTheme.royalBlue.withValues(alpha: .1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.straighten,
                            color: AppTheme.royalBlue,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                item.$1,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppTheme.muted,
                                  fontSize: 11,
                                ),
                              ),
                              Text(
                                '${item.$2}"',
                                style: const TextStyle(
                                  color: AppTheme.navy,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {},
              child: const Text('View Full Measurements'),
            ),
          ),
        ],
      ),
    );
  }
}

class _SavedDesignsGrid extends StatelessWidget {
  const _SavedDesignsGrid();

  static const designs = [
    (
      'Royal Blue Kameez',
      'Traditional',
      [Color(0xFF2563EB), Color(0xFF60A5FA)],
    ),
    ('Ivory Formal Suit', 'Formal', [Color(0xFF0B1B3F), Color(0xFF93C5FD)]),
    ('Minimal Waistcoat', 'Men', [Color(0xFF14B8A6), Color(0xFFA7F3D0)]),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 228,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _DesignCard(design: designs[0], height: 220)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              children: [
                _DesignCard(design: designs[1], height: 104),
                const SizedBox(height: 12),
                _DesignCard(design: designs[2], height: 104),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DesignCard extends StatelessWidget {
  const _DesignCard({required this.design, required this.height});

  final (String, String, List<Color>) design;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: design.$3,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: design.$3.first.withValues(alpha: .18),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -12,
            top: -8,
            child: Icon(
              Icons.checkroom,
              size: height > 150 ? 104 : 62,
              color: Colors.white.withValues(alpha: .16),
            ),
          ),
          Positioned(
            right: 10,
            bottom: 38,
            child: Icon(
              Icons.auto_awesome,
              color: Colors.white.withValues(alpha: .28),
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  design.$1,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  design.$2,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: .84),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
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

class _ActivityTimeline extends StatelessWidget {
  const _ActivityTimeline();

  static const activities = [
    ('Order TF1023 moved to Stitching', '2h ago', AppTheme.royalBlue),
    ('New measurement profile created', 'Yesterday', AppTheme.teal),
    ('Order TF1018 delivered', '3 days ago', Color(0xFF15803D)),
    ('Payment received', '5 days ago', Color(0xFF16A34A)),
  ];

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        children: [
          for (var i = 0; i < activities.length; i++)
            _ActivityRow(
              title: activities[i].$1,
              time: activities[i].$2,
              color: activities[i].$3,
              last: i == activities.length - 1,
            ),
        ],
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({
    required this.title,
    required this.time,
    required this.color,
    required this.last,
  });

  final String title;
  final String time;
  final Color color;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            if (!last)
              Container(width: 2, height: 42, color: const Color(0xFFE8EEF7)),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: last ? 0 : 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppTheme.navy,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  time,
                  style: const TextStyle(color: AppTheme.muted, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _FloatingCustomerNav extends StatelessWidget {
  const _FloatingCustomerNav({
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const items = [
    (Icons.home_rounded, 'Home'),
    (Icons.receipt_long_rounded, 'Orders'),
    (Icons.straighten_rounded, 'Measurements'),
    (Icons.notifications_rounded, 'Notifications'),
    (Icons.person_rounded, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      child: Container(
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .94),
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: Colors.white),
          boxShadow: [
            BoxShadow(
              color: AppTheme.navy.withValues(alpha: .12),
              blurRadius: 28,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: Row(
          children: [
            for (var i = 0; i < items.length; i++)
              Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => onSelected(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: i == selectedIndex
                          ? AppTheme.royalBlue.withValues(alpha: .12)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          items[i].$1,
                          color: i == selectedIndex
                              ? AppTheme.royalBlue
                              : const Color(0xFF94A3B8),
                          size: 22,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          items[i].$2,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: i == selectedIndex
                                ? AppTheme.royalBlue
                                : const Color(0xFF94A3B8),
                            fontSize: 9,
                            fontWeight: i == selectedIndex
                                ? FontWeight.w900
                                : FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CustomerListPage extends StatelessWidget {
  const _CustomerListPage({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.children,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 104),
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppTheme.royalBlue.withValues(alpha: .1),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(icon, color: AppTheme.royalBlue),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppTheme.navy,
                        fontWeight: FontWeight.w900,
                        fontSize: 24,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(color: AppTheme.muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...children.map(
            (child) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactOrderTile extends StatelessWidget {
  const _CompactOrderTile({required this.order});

  final TailorOrder order;

  @override
  Widget build(BuildContext context) {
    final color = _orderStatusColor(order.status);
    return SectionCard(
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: color.withValues(alpha: .12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(Icons.checkroom, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Order #${order.id.replaceAll('ORD-', 'TF')}',
                  style: const TextStyle(
                    color: AppTheme.navy,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  '${order.dressType} - ${order.status.label}',
                  style: const TextStyle(color: AppTheme.muted),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: color),
        ],
      ),
    );
  }
}

class _MeasurementTile extends StatelessWidget {
  const _MeasurementTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Row(
        children: [
          const Icon(Icons.straighten, color: AppTheme.royalBlue),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: AppTheme.navy,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppTheme.royalBlue,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    required this.icon,
    required this.title,
    required this.body,
    required this.time,
  });

  final IconData icon;
  final String title;
  final String body;
  final String time;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppTheme.royalBlue.withValues(alpha: .1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: AppTheme.royalBlue),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppTheme.navy,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(body, style: const TextStyle(color: AppTheme.muted)),
              ],
            ),
          ),
          Text(time, style: const TextStyle(color: AppTheme.muted)),
        ],
      ),
    );
  }
}

class _CustomerProfilePage extends StatelessWidget {
  const _CustomerProfilePage();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 104),
        children: [
          const Text(
            'Profile',
            style: TextStyle(
              color: AppTheme.navy,
              fontWeight: FontWeight.w900,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 16),
          SectionCard(
            child: Row(
              children: [
                Container(
                  width: 62,
                  height: 62,
                  decoration: const BoxDecoration(
                    color: AppTheme.royalBlue,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text(
                      'A',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 24,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Ahmed',
                        style: TextStyle(
                          color: AppTheme.navy,
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        'Customer account',
                        style: TextStyle(color: AppTheme.muted),
                      ),
                    ],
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

Color _orderStatusColor(OrderStatus status) {
  return switch (status) {
    OrderStatus.pending => const Color(0xFFF97316),
    OrderStatus.cutting => const Color(0xFFEAB308),
    OrderStatus.stitching => AppTheme.royalBlue,
    OrderStatus.ready => const Color(0xFF22C55E),
    OrderStatus.delivered => const Color(0xFF15803D),
    OrderStatus.cancelled => AppTheme.danger,
    _ => AppTheme.royalBlue,
  };
}

double _orderProgress(OrderStatus status) {
  return switch (status) {
    OrderStatus.pending => .15,
    OrderStatus.measuring => .25,
    OrderStatus.cutting => .38,
    OrderStatus.stitching => .55,
    OrderStatus.embroidery => .68,
    OrderStatus.ironing => .78,
    OrderStatus.qualityCheck => .88,
    OrderStatus.ready => .95,
    OrderStatus.delivered => 1,
    OrderStatus.cancelled => .08,
  };
}

String _formatDelivery(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${date.day} ${months[date.month - 1]}';
}
