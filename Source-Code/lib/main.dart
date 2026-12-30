import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'services/firestore_service.dart';
import 'services/notification_service.dart';
import 'theme/etiqora_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
    // Seed Firestore catalog collections once when configured.
    FirestoreService().seedCatalogIfEmpty().catchError((_) {});
  } catch (_) {
    // Firebase options can be configured via `flutterfire configure`.
    // The app remains browsable and auth screens show a friendly notice.
  }
  NotificationService.instance.initialize().catchError((_) {});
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
