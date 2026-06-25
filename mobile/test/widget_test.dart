import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tailorflow_mobile/main.dart';

void main() {
  testWidgets('TailorFlow app loads role onboarding', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TailorFlowApp());

    expect(find.text('TailorFlow'), findsOneWidget);
    expect(find.text('Continue as'), findsOneWidget);
    expect(find.text('Admin'), findsOneWidget);
    expect(find.text('Owner'), findsOneWidget);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -250));
    await tester.pumpAndSettle();
    expect(find.text('Customer'), findsOneWidget);
  });

  testWidgets('Admin role opens operations workspace', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TailorFlowApp());

    await tester.tap(find.text('Admin'));
    await tester.pumpAndSettle();

    expect(find.text('Admin Control Center'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);

    await tester.tap(find.text('Customers'));
    await tester.pumpAndSettle();

    expect(find.text('Customer Management'), findsOneWidget);
    expect(find.text('Ayesha Malik'), findsOneWidget);
  });

  testWidgets('Customer role opens customer portal', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TailorFlowApp());

    await tester.drag(find.byType(Scrollable).first, const Offset(0, -250));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Customer'));
    await tester.pumpAndSettle();

    expect(find.text('Good Morning, Ahmed 👋'), findsOneWidget);
    expect(find.text('Current Orders'), findsOneWidget);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.text('My Measurements'), findsOneWidget);
  });
}
