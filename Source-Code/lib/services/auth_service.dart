import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthException implements Exception {
  const AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}

class AuthService {
  AuthService({
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
  })  : _firebaseAuthOverride = firebaseAuth,
        _googleSignInOverride = googleSignIn;

  final FirebaseAuth? _firebaseAuthOverride;
  final GoogleSignIn? _googleSignInOverride;

  static bool get isFirebaseInitialized => Firebase.apps.isNotEmpty;

  static bool get isGoogleSignInSupported {
    if (kIsWeb) return true;
    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
  }

  FirebaseAuth _requireAuth() {
    final override = _firebaseAuthOverride;
    if (override != null) return override;
    if (!isFirebaseInitialized) {
      throw const AuthException(
        'Firebase is not configured yet. Run `flutterfire configure` and add your Firebase options to enable sign-in.',
      );
    }
    return FirebaseAuth.instance;
  }

  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      return await _requireAuth().signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw AuthException(_friendlyErrorMessage(e));
    }
  }

  Future<UserCredential> registerWithEmailAndPassword({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _requireAuth().createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      await credential.user?.updateDisplayName(fullName.trim());
      return credential;
    } on FirebaseAuthException catch (e) {
      throw AuthException(_friendlyErrorMessage(e));
    }
  }

  Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      await _requireAuth().sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw AuthException(_friendlyErrorMessage(e));
    }
  }

  Future<UserCredential> signInWithGoogle() async {
    if (!isGoogleSignInSupported) {
      throw const AuthException(
        'Google Sign-In is not supported on this platform.',
      );
    }
    try {
      final auth = _requireAuth();
      if (kIsWeb) {
        return await auth.signInWithPopup(GoogleAuthProvider());
      }
      final googleSignIn = _googleSignInOverride ?? GoogleSignIn();
      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        throw const AuthException('Google Sign-In was cancelled.');
      }
      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      return await auth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw AuthException(_friendlyErrorMessage(e));
    }
  }

  Future<void> signOut() async {
    if (!isFirebaseInitialized && _firebaseAuthOverride == null) return;
    await _requireAuth().signOut();
    if (isGoogleSignInSupported && !kIsWeb) {
      await (_googleSignInOverride ?? GoogleSignIn()).signOut();
    }
  }

  String _friendlyErrorMessage(FirebaseAuthException exception) {
    switch (exception.code) {
      case 'invalid-email':
        return 'The email address format is invalid.';
      case 'user-not-found':
        return 'No account was found with that email.';
      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect email or password. Please try again.';
      case 'email-already-in-use':
        return 'An account already exists with this email.';
      case 'weak-password':
        return 'Please choose a stronger password.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'too-many-requests':
        return 'Too many attempts. Please wait a moment and try again.';
      case 'network-request-failed':
        return 'Network error. Please check your connection.';
      default:
        return exception.message ?? 'Authentication failed. Please try again.';
    }
  }
}
