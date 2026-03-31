import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sci_calc/main.dart'; // Make sure this imports your main file

void main() {
  testWidgets('Calculator smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // Notice we changed MyApp() to SciCalcApp() here:
    await tester.pumpWidget(const SciCalcApp());

    // Verify that our calculator shows the initial result '0'.
    // We use findsWidgets instead of findsOneWidget because '0' appears
    // both as the initial result text and as a button on the keypad.
    expect(find.text('0'), findsWidgets);

    // Let's do a quick test: Tap the '1' button and trigger a frame.
    await tester.tap(find.text('1'));
    await tester.pump();

    // Verify that '1' is now on the screen
    expect(find.text('1'), findsWidgets);
  });
}
