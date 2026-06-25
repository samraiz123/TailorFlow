import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/section_card.dart';

class MeasurementFormScreen extends StatefulWidget {
  const MeasurementFormScreen({required this.title, super.key});

  final String title;

  @override
  State<MeasurementFormScreen> createState() => _MeasurementFormScreenState();
}

class _MeasurementFormScreenState extends State<MeasurementFormScreen> {
  String gender = 'Male';
  String dressType = 'Shalwar Kameez';

  static const maleTypes = ['Shalwar Kameez', 'Kurta', 'Waistcoat', 'Suit'];
  static const femaleTypes = ['Suit', 'Frock', 'Abaya', 'Lehenga'];
  static const fields = [
    'Neck',
    'Chest',
    'Waist',
    'Hips',
    'Shoulder Width',
    'Sleeve Length',
    'Shirt Length',
    'Trouser Length',
    'Inseam',
    'Outseam',
  ];

  @override
  Widget build(BuildContext context) {
    final types = gender == 'Male' ? maleTypes : femaleTypes;

    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ScreenHeader(
            title: 'Manual Measurement',
            subtitle:
                'Structured templates only. No AI capture in this version.',
          ),
          const SizedBox(height: 16),
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'Male', label: Text('Male')),
                    ButtonSegment(value: 'Female', label: Text('Female')),
                  ],
                  selected: {gender},
                  onSelectionChanged: (value) {
                    setState(() {
                      gender = value.first;
                      dressType = gender == 'Male'
                          ? maleTypes.first
                          : femaleTypes.first;
                    });
                  },
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  value: dressType,
                  items: types
                      .map(
                        (type) =>
                            DropdownMenuItem(value: type, child: Text(type)),
                      )
                      .toList(),
                  onChanged: (value) =>
                      setState(() => dressType = value ?? types.first),
                  decoration: const InputDecoration(labelText: 'Dress type'),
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
                  'Measurement Fields',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
                ),
                const SizedBox(height: 12),
                for (final field in fields) ...[
                  TextFormField(
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: field,
                      suffixText: 'in',
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          SectionCard(
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(
                    Icons.bookmark_add_outlined,
                    color: AppTheme.royalBlue,
                  ),
                  title: const Text('Save as template'),
                  subtitle: Text('$gender • $dressType'),
                  trailing: Switch(value: true, onChanged: (_) {}),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(
                    Icons.image_outlined,
                    color: AppTheme.royalBlue,
                  ),
                  title: const Text('Reference images'),
                  subtitle: const Text(
                    'Attach front, detail, fabric, or inspiration photos',
                  ),
                  trailing: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.add_photo_alternate_outlined),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.save_outlined),
            label: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
