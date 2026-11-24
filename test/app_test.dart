import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intrams_scoreboard_schedule/app.dart';

void main() {
  testWidgets('Home screen shows live and upcoming sections', (tester) async {
    await tester.pumpWidget(const IntramsApp());

    expect(find.text('Live now'), findsOneWidget);
    expect(find.text('Up next'), findsOneWidget);
  });

  testWidgets('wrong admin PIN shows an error', (tester) async {
    await tester.pumpWidget(const IntramsApp());

    await tester.tap(find.byIcon(Icons.lock_outline));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '0000');
    await tester.tap(find.text('Enter'));
    await tester.pumpAndSettle();

    expect(find.text('Incorrect PIN'), findsOneWidget);
  });

  testWidgets('correct admin PIN opens the Admin Panel', (tester) async {
    await tester.pumpWidget(const IntramsApp());

    await tester.tap(find.byIcon(Icons.lock_outline));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '1234');
    await tester.tap(find.text('Enter'));
    await tester.pumpAndSettle();

    expect(find.text('Admin Panel'), findsOneWidget);
  });
}