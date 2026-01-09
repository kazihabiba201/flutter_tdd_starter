import 'package:flutter/material.dart';
import 'package:flutter_tdd_starter/home_screen.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Home Page - Initial UI', (() {
    // Test scenario written in GIVEN–WHEN–THEN format
    testWidgets(
      'GIVEN the Home Page is open '
      'THEN I see a username input field '
      'AND I see a password input field '
      'AND I see a login button',
      (WidgetTester tester) async {
        await tester.pumpWidget(const MyHomePage()); // Find the login button widget from the widget tree
        await tester.pump(); // Let the widget tree complete initial build

        // Assert that username, password fields and login button exist
        expect(find.byKey(MyHomePage.usernameInputKey), findsOneWidget);
        expect(find.byKey(MyHomePage.passwordInputKey), findsOneWidget);
        expect(find.byKey(MyHomePage.loginButtonKey), findsOneWidget);
      },
    );
  }));

  group('Home Page - Password field', (() {
    // Test scenario written in GIVEN–WHEN–THEN format
    testWidgets(
      'GIVEN the Home Page is open '
      'WHEN I type a value into the password field '
      'THEN I see a password is Obscure ',
      (WidgetTester tester) async {
        await tester.pumpWidget(const MyHomePage()); // Find the login button widget from the widget tree
        await tester.pump(); // Let the widget tree complete initial build

        // Get the password field widget
        final passwordInput = tester.widget(find.byKey(MyHomePage.passwordInputKey)) as TextField;
        // Assert that the password is hidden (obscureText is true)
        expect(passwordInput.obscureText, true);
      },
    );
  }));

  group('Home Page - Login Button State', (() {
    testWidgets(
      // Test scenario written in GIVEN–WHEN–THEN format
      'GIVEN the Home Page is open '
      'WHEN I type a value into the username field '
      'AND I type a value into the password field '
      'THEN I see the login button is not disable ',
      (WidgetTester tester) async {
        await tester.pumpWidget(const MyHomePage()); // Find the login button widget from the widget tree
        await tester.pump(); // Let the widget tree complete initial build

        await tester.enterText(find.byKey(MyHomePage.usernameInputKey), 'username'); // Act: Enter text into the username input field
        await tester.enterText(find.byKey(MyHomePage.passwordInputKey), 'password'); // Act: Enter text into the password input field

        await tester.pumpAndSettle(); // Wait for all UI updates and state changes to finish

        final loginButton = tester.widget(find.byKey(MyHomePage.loginButtonKey)) as ElevatedButton;
        expect(loginButton.onPressed, isNotNull); // Find the login button widget from the widget tree
      },
    );
  }));
}
