import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:calculadora_lab/app.dart';

void main() {
  testWidgets('calculator solves a sum with the new layout', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CalculatorApp());
    await tester.pumpAndSettle();

    final initialDisplay = tester.widget<Text>(
      find.byKey(const Key('display-value')),
    );

    expect(initialDisplay.data, '0');
    expect(find.text('C'), findsOneWidget);
    expect(find.text('×'), findsOneWidget);

    await tester.tap(find.text('7'));
    await tester.pump();
    await tester.tap(find.text('+'));
    await tester.pump();
    await tester.tap(find.text('5'));
    await tester.pump();
    await tester.tap(find.text('='));
    await tester.pump();

    final displayText = tester.widget<Text>(
      find.byKey(const Key('display-value')),
    );

    expect(displayText.data, '12');
    expect(find.text('7 + 5 ='), findsOneWidget);
  });
}
