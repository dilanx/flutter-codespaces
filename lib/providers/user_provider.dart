import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_app/models/user.dart';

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
      final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate();
      if (googleUser == null) return; // User cancelled the sign-in

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      final firebase.AuthCredential credential = firebase.GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: null, // 앱 환경 구축시 활성화
      );
      await _auth.signInWithCredential(credential);
    } on firebase.FirebaseAuthException catch (e) {
      throw Exception(e.message);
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
    // No need to check isSignedIn, signOut will not throw if not signed in.
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}
