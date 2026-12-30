# Etiqora — Android Release & APK Generation Guide

This guide covers configuring Firebase, verifying the Flutter project, and building an optimized release APK for Android devices.

## 1. Prerequisites

- Flutter SDK (`>= 3.3.0`) on `PATH`
- Android Studio / Android SDK (API 34 recommended)
- Java JDK 17
- Firebase CLI & FlutterFire CLI (for live Firebase Auth + Firestore)

Verify your environment:

```powershell
flutter doctor -v
```

## 2. Generate Android platform scaffolding & install packages

If the `android/` folder has not yet been generated on your local machine:

```powershell
cd Source-Code
flutter create . --platforms=android
flutter pub get
```

## 3. Configure Firebase (Auth, Google Sign-In & Firestore)

1. Create a Firebase project in the Firebase Console.
2. Enable **Authentication → Sign-in method**:
   - **Email/Password**
   - **Google** (add your Android debug/release SHA-1 fingerprint)
3. Create a **Cloud Firestore** database.
4. Run FlutterFire CLI from `Source-Code/`:

```powershell
dart pub global activate flutterfire_cli
flutterfire configure
```

5. Place the generated `google-services.json` at `Source-Code/android/app/google-services.json` (do not commit private production keys publicly).
6. Update `lib/main.dart` to pass `options: DefaultFirebaseOptions.currentPlatform` to `Firebase.initializeApp(...)` after `flutterfire configure` creates `lib/firebase_options.dart`.
7. Deploy security rules from `Source-Code/firestore.rules`:

```powershell
firebase deploy --only firestore:rules
```

## 4. Verify code & run tests

```powershell
cd Source-Code
flutter analyze
flutter test
```

Test suites included:
- `test/auth_validators_test.dart` — name, email, password strength, confirm password
- `test/features_test.dart` — countries, 8 categories, etiquette guides, quiz, checklist, daily tips, search, favorites, stats
- `test/widget_test.dart` — Splash → Onboarding → Login → Guest → all 5 bottom navigation tabs

## 5. Build the release APK

Standard universal APK:

```powershell
cd Source-Code
flutter clean
flutter pub get
flutter build apk --release
```

Recommended smaller per-ABI APKs for Android phones:

```powershell
flutter build apk --release --split-per-abi
```

## 6. Copy APK to `apk/` and install

```powershell
Copy-Item .\build\app\outputs\flutter-apk\app-release.apk ..\apk\etiqora-1.0.0.apk
adb install -r ..\apk\etiqora-1.0.0.apk
```

Or run directly on a connected Android device:

```powershell
flutter install
```
