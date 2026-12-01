import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:status_card_app/main.dart';

void main() {
  testWidgets('Status card shows title and status badge',
      (WidgetTester tester) async {
    await tester.pumpWidget(const RunMyApp());
    await tester.pumpAndSettle();

    expect(find.text('Flutter Theme Lab'), findsOneWidget);
    expect(find.text('Status: Online'), findsOneWidget);
  });

  testWidgets('Switch toggles theme mode', (WidgetTester tester) async {
    await tester.pumpWidget(const RunMyApp());
    await tester.pumpAndSettle();

    expect(find.byType(Switch), findsOneWidget);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    final BuildContext context = tester.element(find.text('Flutter Theme Lab'));
    expect(Theme.of(context).brightness, Brightness.dark);
  });
}
