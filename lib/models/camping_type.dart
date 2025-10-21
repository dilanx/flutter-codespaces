import 'package:hive/hive.dart';
import 'review.dart';

part 'camping_type.g.dart';

@HiveType(typeId: 1)
class CampingType extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String imageUrl;

  @HiveField(4)
  final double price;

  @HiveField(5)
  final double rating;

  @HiveField(6)
  final List<Review> reviews;

  CampingType({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.rating,
    required this.reviews,
  });
}
