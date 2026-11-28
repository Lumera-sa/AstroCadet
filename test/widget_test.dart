import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:astrocadet/main.dart';

void main() {
  testWidgets('AstroCadet app loads splash screen test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AstroCadetApp());

    // Verify that the splash screen text/button is present.
    expect(find.text('AstroCadet'), findsOneWidget);
    expect(find.text('Start Mission'), findsOneWidget);
  });
}