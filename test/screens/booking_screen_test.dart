import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app/screens/booking_screen.dart';

void main() {
  Widget createBookingScreen() {
    return const MaterialApp(
      home: BookingScreen(campingTypeId: 'c1'),
    );
  }

  testWidgets('BookingScreen shows date and person selection widgets', (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(createBookingScreen());

    // Assert
    expect(find.text('Select Date'), findsOneWidget);
    expect(find.byIcon(Icons.calendar_today), findsOneWidget);
    expect(find.text('Number of People'), findsOneWidget);
    expect(find.byIcon(Icons.remove), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
