import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app/models/camping_type.dart';
import 'package:flutter_app/providers/campsite_provider.dart';
import 'package:flutter_app/screens/details_screen.dart';
import 'package:provider/provider.dart';

// A mock CampsiteProvider to control its state for testing
class FakeCampsiteProvider extends CampsiteProvider {
  FakeCampsiteProvider() : super(init: false);

  List<CampingType> _mockCampsites = [];

  void setMockCampsites(List<CampingType> campsites) {
    _mockCampsites = campsites;
    notifyListeners();
  }

  @override
  CampingType? findById(String id) {
    try {
      return _mockCampsites.firstWhere((camp) => camp.id == id);
    } catch (e) {
      return null;
    }
  }
}

Widget createDetailsScreen(
    {required FakeCampsiteProvider provider, required String campingTypeId}) {
  return ChangeNotifierProvider<CampsiteProvider>.value(
    value: provider,
    child: MaterialApp(
      home: DetailsScreen(campingTypeId: campingTypeId),
    ),
  );
}

void main() {
  late FakeCampsiteProvider fakeCampsiteProvider;
  final mockCampsite = CampingType(
    id: 'c1',
    name: 'Mountain View Camp',
    description: 'A beautiful campsite with a view of the mountains.',
    imageUrl: 'https://via.placeholder.com/400',
    price: 150.0,
    rating: 4.8,
    reviews: [],
  );

  setUp(() {
    fakeCampsiteProvider = FakeCampsiteProvider();
    fakeCampsiteProvider.setMockCampsites([mockCampsite]);
  });

  testWidgets('DetailsScreen shows AppBar and campsite name',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(createDetailsScreen(
      provider: fakeCampsiteProvider,
      campingTypeId: 'c1',
    ));

    // Act
    // In a real app, we might need to wait for data fetching.
    // Here, the data is provided synchronously by the fake provider.
    await tester.pump();

    // Assert
    expect(find.byType(AppBar), findsOneWidget);
    expect(find.text('Camping Details'), findsOneWidget);
    expect(find.text('Mountain View Camp'), findsOneWidget);
  });
}
