import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/splash_screen.dart';
import 'services/firestore_service.dart';
import 'services/notification_service.dart';
import 'theme/etiqora_theme.dart';
import 'widgets/app_error_boundary.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppErrorBoundary.install();

  // Android phone polish: crisp edge-to-edge status bar & portrait ergonomics.
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: EtiqoraColors.surface,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  try {
    await Firebase.initializeApp();
    FirestoreService.configureOfflinePersistence();
    // Defer catalog seeding so the first frame paints immediately.
    unawaited(FirestoreService().seedCatalogIfEmpty().catchError((_) {}));
  } catch (_) {
    // Firebase options can be configured via `flutterfire configure`.
    // The app remains browsable and auth screens show a friendly notice.
  }

  // Defer notification setup until after initial launch frame work begins.
  unawaited(NotificationService.instance.initialize().catchError((_) {}));

  runApp(const EtiqoraApp());
}

class EtiqoraApp extends StatelessWidget {
  const EtiqoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Etiqora',
      debugShowCheckedModeBanner: false,
      theme: EtiqoraTheme.light,
      home: const SplashScreen(),
    );
  }
}
