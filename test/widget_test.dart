import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:service_hub/app.dart';
import 'package:service_hub/pages/welcome_page.dart';

void main() {
  testWidgets('shows actionable Firebase setup guidance when unconfigured', (
    tester,
  ) async {
    await tester.pumpWidget(
      const ServiceHubApp(
        firebaseReady: false,
        initializationError: 'Firebase options are missing',
      ),
    );

    expect(find.text('Connect your Firebase project'), findsOneWidget);
    expect(find.textContaining('flutterfire configure'), findsOneWidget);
    expect(find.text('Firebase options are missing'), findsOneWidget);
  });

  testWidgets('welcome page navigates to registration and validates fields', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: WelcomePage()),
    );

    await tester.tap(find.byKey(const ValueKey('create-account')));
    await tester.pumpAndSettle();
    expect(find.text('Start your workspace'), findsOneWidget);

    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your email address.'), findsOneWidget);
    expect(find.text('Enter a password.'), findsOneWidget);
    expect(find.text('Confirm your password.'), findsOneWidget);
  });

  testWidgets('welcome page opens the existing-user login form', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: WelcomePage()),
    );

    await tester.tap(find.byKey(const ValueKey('login')));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign in to manage your services.'), findsOneWidget);
  });
}
