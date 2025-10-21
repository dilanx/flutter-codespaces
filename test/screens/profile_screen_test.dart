import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:flutter_app/models/user.dart';
import 'package:flutter_app/providers/user_provider.dart';
import 'package:flutter_app/screens/profile_screen.dart';

// A mock UserProvider to control its state for testing
class FakeUserProvider extends UserProvider {
  bool _isAuthenticated = false;
  User? _user;

  @override
  bool get isAuthenticated => _isAuthenticated;

  @override
  User? get user => _user;

  void setAuthenticated(bool value, {User? user}) {
    _isAuthenticated = value;
    _user = user;
    notifyListeners();
  }

  @override
  Future<void> signInWithEmail(String email, String password) async {
    // Do nothing for mock
  }

  @override
  Future<void> signUpWithEmail(String email, String password) async {
    // Do nothing for mock
  }

  @override
  Future<void> signInWithGoogle() async {
    // Do nothing for mock
  }

  @override
  Future<void> logout() async {
    // Do nothing for mock
  }
}

Widget createProfileScreen(FakeUserProvider provider) {
  return ChangeNotifierProvider<UserProvider>.value(
    value: provider,
    child: const MaterialApp(
      home: ProfileScreen(),
    ),
  );
}

void main() {
  group('ProfileScreen', () {
    late FakeUserProvider fakeUserProvider;

    setUp(() {
      fakeUserProvider = FakeUserProvider();
    });

    testWidgets('shows login view when user is not authenticated', (WidgetTester tester) async {
      // Arrange
      fakeUserProvider.setAuthenticated(false);
      await tester.pumpWidget(createProfileScreen(fakeUserProvider));

      // Assert
      expect(find.text('Login with Email'), findsOneWidget);
      expect(find.text('Sign Up'), findsOneWidget);
      expect(find.text('Login with Google'), findsOneWidget);
      expect(find.byType(TextField), findsNWidgets(2));
      expect(find.text('Logout'), findsNothing);
    });

    testWidgets('shows profile view when user is authenticated', (WidgetTester tester) async {
      // Arrange
      final mockUser = User(
        id: '123',
        name: 'Test User',
        email: 'test@example.com',
        profileImageUrl: 'https://via.placeholder.com/150',
      );
      fakeUserProvider.setAuthenticated(true, user: mockUser);
      await tester.pumpWidget(createProfileScreen(fakeUserProvider));

      // Re-pump the widget to allow the network image to load (even though it's a placeholder)
      await tester.pump();

      // Assert
      expect(find.text('Logout'), findsOneWidget);
      expect(find.text('Test User'), findsOneWidget);
      expect(find.text('test@example.com'), findsOneWidget);
      expect(find.byType(CircleAvatar), findsOneWidget);
      expect(find.text('Login with Google'), findsNothing);
    });
  });
}
