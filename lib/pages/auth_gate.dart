import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'services_page.dart';
import 'welcome_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _AuthErrorPage(message: snapshot.error.toString());
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final user = snapshot.data;
        return user == null ? const WelcomePage() : ServicesPage(user: user);
      },
    );
  }
}

class _AuthErrorPage extends StatelessWidget {
  const _AuthErrorPage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child:
              SelectableText('Unable to check your sign-in status.\n$message'),
        ),
      ),
    );
  }
}
