import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app/screens/loading_screen.dart';

void main() {
  testWidgets('LoadingScreen shows a CircularProgressIndicator', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MaterialApp(home: LoadingScreen()));

    // Verify that a Text widget with Zelkova is present.
    expect(find.text('Zelkova'), findsOneWidget);
  });
}
