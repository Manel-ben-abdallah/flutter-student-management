// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestion_etudiants/main.dart';

void main() {
  testWidgets('Application launches successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the app title is present
    expect(find.text('Gestion Étudiants'), findsWidgets);

    // Verify that login page is displayed
    expect(find.byType(TextField), findsWidgets);
  });

  testWidgets('Login form validates empty fields', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Find and tap the login button
    final loginButton = find.byType(ElevatedButton);
    expect(loginButton, findsWidgets);

    // Tap login button without entering credentials
    await tester.tap(loginButton.first);
    await tester.pumpAndSettle();

    // Verify validation messages appear
    expect(find.text('Veuillez entrer votre email'), findsOneWidget);
    expect(find.text('Veuillez entrer votre mot de passe'), findsOneWidget);
  });

  testWidgets('Email validation works', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Find email field and enter invalid email
    final emailFields = find.byType(TextFormField);
    await tester.enterText(emailFields.first, 'invalidemail');
    await tester.pumpAndSettle();

    // Find and tap login button
    final loginButton = find.byType(ElevatedButton);
    await tester.tap(loginButton.first);
    await tester.pumpAndSettle();

    // Verify error message for invalid email
    expect(find.text('Veuillez entrer un email valide'), findsWidgets);
  });
}
