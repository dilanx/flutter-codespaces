import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:flutter_app/providers/campsite_provider.dart';
import 'package:flutter_app/screens/explore_screen.dart';
import 'package:flutter_app/models/camping_type.dart';

// Mock CampsiteProvider for testing
class MockCampsiteProvider extends CampsiteProvider {
  @override
  Future<void> fetchCampsites() async {
    // Do nothing
  }

  @override
  List<CampingType> get campsites => [
        CampingType(id: 'c1', name: 'Test Camp 1', description: '', imageUrl: '', price: 100, rating: 4.5, reviews: []),
        CampingType(id: 'c2', name: 'Test Camp 2', description: '', imageUrl: '', price: 200, rating: 4.0, reviews: []),
      ];
}

void main() {
  testWidgets('ExploreScreen displays a list of campsites', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider<CampsiteProvider>(
        create: (_) => MockCampsiteProvider(),
        child: const MaterialApp(
          home: ExploreScreen(),
        ),
      ),
    );

    // Wait for the widgets to build
    await tester.pumpAndSettle();

    // Verify that the campsites are displayed
    expect(find.text('Test Camp 1'), findsOneWidget);
    expect(find.text('Test Camp 2'), findsOneWidget);
  });
}
