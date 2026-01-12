// test/widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ravelo_amc/main.dart'; // Assumes your project name is ravelo_amc

void main() {
  // Use 'group' to organize related tests together.
  // This is helpful as you add more tests for the same screen.
  group('Homepage Widget Test', () {
    // A more descriptive test name.
    testWidgets('loads and displays initial UI elements correctly', (WidgetTester tester) async {
      // ARRANGE: Pump the MyApp widget to build the initial UI.
      await tester.pumpWidget(const MyApp());

      // ACT & ASSERT: Perform checks on the UI.

      // 1. Verify that the AppBar is present and has the correct title.
      //    find.widgetWithText is more specific than find.text.
      expect(find.widgetWithText(AppBar, 'Weather App'), findsOneWidget,
          reason: 'The AppBar with the title "Weather App" should be displayed.');

      // 2. Verify that the placeholder text in the body is visible.
      //    This makes the test more thorough.
      expect(find.text('Weather screen will be built here!'), findsOneWidget,
          reason: 'The placeholder body text should be visible on initial load.');

      // 3. Verify that elements from the default counter app are NOT present.
      //    This confirms the cleanup is correct.
      expect(find.text('0'), findsNothing,
          reason: 'The default counter text "0" should not be found.');

      expect(find.byIcon(Icons.add), findsNothing,
          reason: 'The default add icon button should not be found.');
    });

    // You can add more tests here later. For example:
    /*
    testWidgets('shows loading indicator when searching for weather', (WidgetTester tester) async {
      // ... test logic
    });

    testWidgets('displays weather data after a successful search', (WidgetTester tester) async {
      // ... test logic
    });
    */
  });
}
