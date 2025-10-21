import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:flutter_app/screens/home_screen.dart';
import 'package:flutter_app/providers/user_provider.dart';
import 'package:flutter_app/providers/campsite_provider.dart';
import 'package:flutter_app/providers/booking_provider.dart';

void main() {
  setUpAll(() {
    Hive.init(null);
  });

  testWidgets('HomeScreen shows initial content', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => UserProvider()),
          ChangeNotifierProvider(create: (_) => CampsiteProvider()),
          ChangeNotifierProvider(create: (_) => BookingProvider()),
        ],
        child: const MaterialApp(home: HomeScreen()),
      ),
    );

    // Verify that the title and initial text are present.
    expect(find.text('Zelkova Camping'), findsOneWidget);
    expect(find.byType(ListView), findsOneWidget);
  });
}
