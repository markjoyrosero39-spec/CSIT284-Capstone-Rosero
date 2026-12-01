import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intrams_scoreboard_schedule/app.dart';

void main() {
  testWidgets('Home screen shows Live Now section', (tester) async {
    await tester.pumpWidget(const IntramsApp());
    await tester.pumpAndSettle();

    expect(find.text('Live Now'), findsOneWidget);
  });

  testWidgets('wrong admin PIN shows an error', (tester) async {
    await tester.pumpWidget(const IntramsApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.lock_outline));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '0000');
    await tester.tap(find.text('Enter'));
    await tester.pumpAndSettle();

    expect(find.text('Incorrect PIN'), findsOneWidget);
  });

  testWidgets('correct admin PIN clears the error', (tester) async {
    await tester.pumpWidget(const IntramsApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.lock_outline));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '1234');
    await tester.tap(find.text('Enter'));
    await tester.pumpAndSettle(const Duration(seconds: 1));

    expect(find.text('Incorrect PIN'), findsNothing);
  });
}
