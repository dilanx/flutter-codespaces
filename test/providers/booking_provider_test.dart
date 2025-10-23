import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app/models/booking.dart';
import 'package:flutter_app/providers/booking_provider.dart';

void main() {
  late BookingProvider bookingProvider;

  setUp(() {
    bookingProvider = BookingProvider();
  });

  test('createBooking should add a new booking to the list', () async {
    // Arrange
    const campingTypeId = 'c1';
    final date = DateTime.now();
    const numberOfPeople = 2;

    // Act
    await bookingProvider.createBooking(
      campingTypeId: campingTypeId,
      date: date,
      numberOfPeople: numberOfPeople,
    );

    // Assert
    expect(bookingProvider.bookings.length, 1);
    final newBooking = bookingProvider.bookings.first;
    expect(newBooking.campingTypeId, campingTypeId);
    expect(newBooking.date, date);
    expect(newBooking.numberOfPeople, numberOfPeople);
    expect(newBooking.id, isNotNull);
  });
}
