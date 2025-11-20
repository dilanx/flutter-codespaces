import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_naver_login/flutter_naver_login.dart';
import 'package:kakao_flutter_sdk_user/kakao_flutter_sdk_user.dart' as kakao;
import 'package:flutter_app/models/user.dart';
import 'package:http/http.dart' as http;

class UserProvider with ChangeNotifier {
  final firebase.FirebaseAuth _auth = firebase.FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  User? _user;

  // For phone authentication
  String? _verificationId;

  UserProvider() {
    _auth.authStateChanges().listen(_onAuthStateChanged);
  }

  User? get user => _user;
  bool get isAuthenticated => _user != null;

  Future<void> _onAuthStateChanged(firebase.User? firebaseUser) async {
    if (firebaseUser == null) {
      _user = null;
    } else {
      // Here you might want to fetch additional user data from your own backend
      _user = User(
        id: firebaseUser.uid,
        name: firebaseUser.displayName ?? 'No Name',
        email: firebaseUser.email ?? '',
        profileImageUrl: firebaseUser.photoURL ?? '', // This should be fetched from your backend or local storage
      );
    }
    notifyListeners();
  }

  // Backend communication to get custom token
  Future<String> _getFirebaseCustomToken(String provider, String accessToken) async {
    // IMPORTANT: Replace with your actual backend URL
    final Uri url = Uri.parse('https://your-backend.com/auth/$provider');
    //TODO: Use valid URL
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'accessToken': accessToken}),
    );

    if (response.statusCode == 200) {
      final body = json.decode(response.body);
      return body['firebaseToken'];
    } else {
      throw Exception('Failed to get custom token from backend: ${response.body}');
    }
  }


  // Email & Password Authentication
  Future<void> signUpWithEmail(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
    } on firebase.FirebaseAuthException catch (e) {
      throw Exception(e.message);
    }
  }

  Future<void> signInWithEmail(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } on firebase.FirebaseAuthException catch (e) {
      throw Exception(e.message);
    }
  }

 // Google Authentication
Future<void> signInWithGoogle() async {
  try {
    // 1. 'signIn()' 대신 'authenticate()' 호출
    final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate();

    // 사용자가 로그인을 취소하면 googleUser는 null이 됩니다.
    if (googleUser == null) {
      return; // 사용자가 로그인을 취소했습니다.
    }

    final firebase.AuthCredential credential;

    if (kIsWeb) {
      // 2. 웹에서는 기존 방식대로 'idToken'만 사용 (웹은 accessToken이 없음)
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      credential = firebase.GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
    } else {
      // 3. (★중요★) 모바일에서는 'authorizationClient'를 사용해 토큰 요청
      // 'scopes'는 Firebase 인증에 필요한 기본값입니다.
      final GoogleSignInClientAuthorization? authClient =
          await googleUser.authorizationClient.authorizationForScopes(
        <String>['email', 'profile'],
      );

      if (authClient == null) {
        throw Exception('Failed to get authorization client.');
      }

      credential = firebase.GoogleAuthProvider.credential(
        // 'accessToken'을 'googleAuth'가 아닌 'authClient'에서 가져옵니다.
        accessToken: authClient.accessToken,
        idToken: null, // 모바일에서는 idToken 대신 accessToken을 사용
      );
    }

    // 4. Firebase에 로그인
    await _auth.signInWithCredential(credential);

  } on firebase.FirebaseAuthException catch (e) {
    throw Exception(e.message);
  } catch (e) {
    throw Exception('Google sign-in failed: ${e.toString()}');
  }
}

  // Naver Authentication
  Future<void> signInWithNaver() async {
    try {
      final NaverLoginResult result = await FlutterNaverLogin.logIn();

      if (result.status == NaverLoginStatus.loggedIn) {
        final NaverAccessToken accessToken = await FlutterNaverLogin.currentAccessToken;
        final customToken = await _getFirebaseCustomToken('naver', accessToken.accessToken);
        await _auth.signInWithCustomToken(customToken);
      } else {
        // Handle other statuses or do nothing
        return;
      }
    } catch (e) {
      throw Exception('Naver login failed: $e');
    }
  }

  // Kakao Authentication
  Future<void> signInWithKakao() async {
    try {
      final kakao.OAuthToken token = await kakao.UserApi.instance.loginWithKakaoAccount();
      final accessToken = token.accessToken;
      final customToken = await _getFirebaseCustomToken('kakao', accessToken);
      await _auth.signInWithCustomToken(customToken);
    } catch (e) {
      throw Exception('Kakao login failed: $e');
    }
  }


  // Phone Number Authentication
  Future<void> verifyPhoneNumber(String phoneNumber, {
    required Function(String, int?) codeSent,
    required Function(firebase.FirebaseAuthException) verificationFailed,
  }) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: (firebase.PhoneAuthCredential credential) async {
        // Auto-retrieval or instant verification
        await _auth.signInWithCredential(credential);
      },
      verificationFailed: verificationFailed,
      codeSent: (String verificationId, int? resendToken) {
        _verificationId = verificationId;
        codeSent(verificationId, resendToken);
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        _verificationId = verificationId;
      },
    );
  }

  Future<void> signInWithSmsCode(String smsCode) async {
    if (_verificationId == null) {
      throw Exception("No verification ID found. Please verify your phone number first.");
    }
    try {
      final credential = firebase.PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: smsCode,
      );
      await _auth.signInWithCredential(credential);
    } on firebase.FirebaseAuthException catch (e) {
      throw Exception(e.message);
    }
  }

  // Logout
  Future<void> logout() async {
    // Log out from all possible providers, ignoring errors if a user is not signed in with a particular provider.
    try {
      await _googleSignIn.signOut();
    } catch (e) {
      if (kDebugMode) {
        print('Google sign out failed: $e');
      }
    }
    try {
      await FlutterNaverLogin.logOut();
    } catch (e) {
      if (kDebugMode) {
        print('Naver log out failed: $e');
      }
    }
    try {
      await kakao.UserApi.instance.logout();
    } catch (e) {
      if (kDebugMode) {
        print('Kakao log out failed: $e');
      }
    }

    // Finally, sign out from Firebase
    await _auth.signOut();
  }
}