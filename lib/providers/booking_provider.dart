import 'package:flutter/foundation.dart';
import 'package:flutter_app/models/booking.dart';
import 'package:uuid/uuid.dart';

class BookingProvider with ChangeNotifier {
  final List<Booking> _bookings = [];
  List<Booking> get bookings => _bookings;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> createBooking({
    required String campingTypeId,
    required DateTime date,
    required int numberOfPeople,
  }) async {
    _isLoading = true;
    notifyListeners();

    // Simulate a network request
    await Future.delayed(const Duration(seconds: 1));

    final newBooking = Booking(
      id: const Uuid().v4(),
      userId: 'current_user_id', // This would come from UserProvider in a real app
      campingTypeId: campingTypeId,
      date: date,
      numberOfPeople: numberOfPeople,
      options: {},
    );

    _bookings.add(newBooking);
    _isLoading = false;
    notifyListeners();
  }
}
