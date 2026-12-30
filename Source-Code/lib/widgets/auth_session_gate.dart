import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../screens/login_screen.dart';
import '../screens/main_shell_screen.dart';
import '../services/auth_service.dart';
import '../theme/etiqora_theme.dart';

class AuthSessionGate extends StatelessWidget {
  const AuthSessionGate({super.key, this.authService});

  final AuthService? authService;

  @override
  Widget build(BuildContext context) {
    final service = authService ?? AuthService();

    return StreamBuilder<User?>(
      stream: service.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: EtiqoraColors.ivory,
            body: Center(
              child: CircularProgressIndicator(
                color: EtiqoraColors.heritageGold,
              ),
            ),
          );
        }

        final user = snapshot.data;
        if (user != null) {
          service.hydrateUserSession(user);
          final name = (user.displayName?.trim().isNotEmpty ?? false)
              ? user.displayName!.trim()
              : user.email?.split('@').first;
          return MainShellScreen(userName: name);
        }

        return LoginScreen(authService: service);
      },
    );
  }
}
