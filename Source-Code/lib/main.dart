import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'theme/etiqora_theme.dart';

void main() {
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
