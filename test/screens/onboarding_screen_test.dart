import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app/screens/onboarding_screen.dart';

void main() {
  testWidgets('OnboardingScreen shows initial content', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));

    // Verify that the initial text is present.
    expect(find.text('Onboarding Screen'), findsOneWidget);
  });
}
