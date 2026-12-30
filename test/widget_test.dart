import 'package:eperfuma/app.dart';
import 'package:eperfuma/pages/dashboard_page.dart';
import 'package:eperfuma/pages/login_page.dart';
import 'package:eperfuma/pages/onboarding_page.dart';
import 'package:eperfuma/pages/registration_page.dart';
import 'package:eperfuma/pages/splash_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('splash screen leads to onboarding', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(SplashScreen), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.byType(OnboardingPage), findsOneWidget);
    expect(find.byType(StretchingOverscrollIndicator), findsNothing);
  });

  testWidgets('onboarding steps through to registration', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: OnboardingPage()));

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.byType(RegistrationPage), findsOneWidget);
  });

  testWidgets('sign up validates every field', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: RegistrationPage()));

    Future<void> submit() async {
      final signUp = find.text('SIGN UP');
      // Let the scroll to the focused field finish before tapping.
      await tester.pumpAndSettle();
      await tester.ensureVisible(signUp);
      await tester.pumpAndSettle();
      await tester.tap(signUp);
      await tester.pumpAndSettle();
    }

    await submit();
    for (final message in [
      'Full name is required',
      'Email is required',
      'Phone number is required',
      'Address is required',
      'Gender is required',
      'Password is required',
      'Please confirm your password',
    ]) {
      expect(find.text(message), findsOneWidget);
    }

    final fields = find.byType(TextFormField);
    expect(fields, findsNWidgets(6));
    const values = [
      'Test User',
      'test@example.com',
      '12ab',
      '1 Test Street',
      'secret123',
      'different',
    ];
    for (var i = 0; i < values.length; i++) {
      await tester.enterText(fields.at(i), values[i]);
    }
    final gender = find.byType(DropdownButtonFormField<String>);
    await tester.ensureVisible(gender);
    await tester.tap(gender);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Female').last);
    await tester.pumpAndSettle();

    await submit();
    expect(find.text('Enter a valid phone number'), findsOneWidget);
    expect(find.text('Passwords do not match'), findsOneWidget);
    expect(find.text('Gender is required'), findsNothing);

    await tester.enterText(fields.at(2), '+1 555-010-0000');
    await tester.enterText(fields.at(5), 'secret123');
    await submit();
    expect(find.byType(DashboardPage), findsOneWidget);
  });

  testWidgets('login requires email and password', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    final signIn = find.text('SIGN IN');
    await tester.ensureVisible(signIn);
    await tester.tap(signIn);
    await tester.pumpAndSettle();

    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
    expect(find.byType(LoginPage), findsOneWidget);
  });
}
