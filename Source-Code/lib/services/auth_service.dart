import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'favorites_manager.dart';
import 'learning_stats_manager.dart';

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

  FirebaseAuth? get _maybeAuth {
    if (_firebaseAuthOverride != null) return _firebaseAuthOverride;
    if (!isFirebaseInitialized) return null;
    try {
      return FirebaseAuth.instance;
    } catch (_) {
      return null;
    }
  }

  FirebaseAuth _requireAuth() {
    final auth = _maybeAuth;
    if (auth == null) {
      throw const AuthException(
        'Firebase is not configured yet. Run `flutterfire configure` and add your Firebase options to enable sign-in.',
      );
    }
    return auth;
  }

  /// Current authenticated Firebase user, or `null` when signed out / unconfigured.
  User? get currentUser => _maybeAuth?.currentUser;

  /// Reactive session stream emitting whenever auth state changes.
  Stream<User?> get authStateChanges {
    final auth = _maybeAuth;
    if (auth == null) return Stream<User?>.value(null);
    return auth.authStateChanges();
  }

  Future<void> hydrateUserSession(User? user) async {
    if (user == null) return;
    await Future.wait([
      FavoritesManager.instance.loadFromFirestore(uid: user.uid),
      LearningStatsManager.instance.loadFromFirestore(uid: user.uid),
    ]);
  }

  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _requireAuth().signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      await hydrateUserSession(credential.user);
      return credential;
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
      final user = credential.user;
      if (user != null) {
        await user.updateDisplayName(fullName.trim());
        await user.reload();
        await hydrateUserSession(_maybeAuth?.currentUser ?? user);
      }
      return credential;
    } on FirebaseAuthException catch (e) {
      throw AuthException(_friendlyErrorMessage(e));
    }
  }

  Future<void> sendEmailVerification() async {
    final user = currentUser;
    if (user == null || user.emailVerified) return;
    try {
      await user.sendEmailVerification();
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
      UserCredential credential;
      if (kIsWeb) {
        credential = await auth.signInWithPopup(GoogleAuthProvider());
      } else {
        final googleSignIn = _googleSignInOverride ?? GoogleSignIn();
        final googleUser = await googleSignIn.signIn();
        if (googleUser == null) {
          throw const AuthException('Google Sign-In was cancelled.');
        }
        final googleAuth = await googleUser.authentication;
        final oauthCredential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );
        credential = await auth.signInWithCredential(oauthCredential);
      }
      await hydrateUserSession(credential.user);
      return credential;
    } on FirebaseAuthException catch (e) {
      throw AuthException(_friendlyErrorMessage(e));
    }
  }

  Future<void> signOut() async {
    final auth = _maybeAuth;
    if (auth != null) {
      await auth.signOut();
    }
    if (isGoogleSignInSupported && !kIsWeb && _firebaseAuthOverride == null) {
      try {
        await (_googleSignInOverride ?? GoogleSignIn()).signOut();
      } catch (_) {
        // Ignore Google sign-out errors if user signed in with email/password.
      }
    }
    FavoritesManager.instance.clear();
    LearningStatsManager.instance.resetChecklist();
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
