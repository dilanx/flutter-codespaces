import 'package:hive/hive.dart';

part 'review.g.dart';

@HiveType(typeId: 3)
class Review extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String campingTypeId;

  @HiveField(3)
  final double rating;

  @HiveField(4)
  final String comment;

  Review({
    required this.id,
    required this.userId,
    required this.campingTypeId,
    required this.rating,
    required this.comment,
  });
}
