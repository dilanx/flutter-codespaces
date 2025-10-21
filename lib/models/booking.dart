import 'package:hive/hive.dart';

part 'booking.g.dart';

@HiveType(typeId: 2)
class Booking extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String campingTypeId;

  @HiveField(3)
  final DateTime date;

  @HiveField(4)
  final int numberOfPeople;

  @HiveField(5)
  final Map<String, dynamic> options;

  Booking({
    required this.id,
    required this.userId,
    required this.campingTypeId,
    required this.date,
    required this.numberOfPeople,
    required this.options,
  });
}
