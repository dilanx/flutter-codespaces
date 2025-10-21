import '../models/camping_type.dart';
import '../models/review.dart';

class ApiService {
  Future<List<CampingType>> fetchCampsites() async {
    // Simulate a network delay
    await Future.delayed(const Duration(seconds: 1));

    // Mock data
    return [
      CampingType(
        id: 'c1',
        name: 'Glamping Paradise',
        description: 'Luxury glamping with a view.',
        imageUrl: 'https://via.placeholder.com/300x200.png?text=Glamping',
        price: 200.0,
        rating: 4.8,
        reviews: await fetchReviewsForCampsite('c1'),
      ),
      CampingType(
        id: 'c2',
        name: 'Auto-Camping Haven',
        description: 'Spacious lots for your vehicle.',
        imageUrl: 'https://via.placeholder.com/300x200.png?text=Auto-Camping',
        price: 100.0,
        rating: 4.5,
        reviews: await fetchReviewsForCampsite('c2'),
      ),
      CampingType(
        id: 'c3',
        name: 'Forest Retreat',
        description: 'Get back to nature.',
        imageUrl: 'https://via.placeholder.com/300x200.png?text=Forest+Retreat',
        price: 80.0,
        rating: 4.2,
        reviews: await fetchReviewsForCampsite('c3'),
      ),
    ];
  }

  Future<List<Review>> fetchReviewsForCampsite(String campsiteId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Mock reviews based on campsiteId
    final allReviews = {
      'c1': [
        Review(id: 'r1', userId: 'u1', campingTypeId: 'c1', rating: 5, comment: 'Amazing experience!'),
        Review(id: 'r2', userId: 'u2', campingTypeId: 'c1', rating: 4, comment: 'Great, but a bit pricey.'),
      ],
      'c2': [
        Review(id: 'r3', userId: 'u3', campingTypeId: 'c2', rating: 4, comment: 'Lots of space and clean facilities.'),
      ],
      'c3': [
        Review(id: 'r4', userId: 'u4', campingTypeId: 'c3', rating: 4, comment: 'Beautiful and quiet.'),
        Review(id: 'r5', userId: 'u5', campingTypeId: 'c3', rating: 5, comment: 'Will visit again!'),
      ],
    };

    return allReviews[campsiteId] ?? <Review>[];
  }

  Future<List<CampingType>> fetchFeaturedCampsites() async {
    // Simulate a network delay
    await Future.delayed(const Duration(seconds: 1));

    // For now, return a subset of the mock data as featured
    final allCampsites = await fetchCampsites();
    return allCampsites.take(2).toList();
  }
}