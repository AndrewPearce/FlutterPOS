import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_pos/main.dart';

void main() {
  testWidgets('Menu opens deliveries with today and a working date picker', (
    tester,
  ) async {
    await tester.pumpWidget(const FlutterPosApp());

    expect(find.text('Sales'), findsOneWidget);
    expect(find.text('Returns'), findsOneWidget);
    await tester.tap(find.text('Deliveries'));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(DeliveriesScreen));
    final today = MaterialLocalizations.of(context)
        .formatMediumDate(DateTime.now());
    expect(find.text(today), findsOneWidget);
    expect(find.text('Scan barcodes'), findsOneWidget);
    expect(find.text('View Delivery'), findsOneWidget);

    await tester.tap(find.text(today));
    await tester.pumpAndSettle();
    expect(find.byType(DatePickerDialog), findsOneWidget);
    await tester.tap(find.text('15'));
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    final now = DateTime.now();
    final selected = MaterialLocalizations.of(context)
        .formatMediumDate(DateTime(now.year, now.month, 15));
    expect(find.text(selected), findsOneWidget);
  });
}
