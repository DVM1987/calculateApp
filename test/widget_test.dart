// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:calculateapp/main.dart';
import 'package:calculateapp/providers/calculator_provider.dart';
import 'package:calculateapp/providers/settings_provider.dart';

void main() {
  testWidgets('Calculator app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // We need to wrap the app in MultiProvider because MyApp expects it,
    // or rather, MyApp's children (MainScreen) expect to find these providers.
    // In main.dart, MultiProvider wraps MyApp.
    // Here we replicate that structure.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => CalculatorProvider()),
          ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ],
        child: const MyApp(),
      ),
    );

    // Verify that the title 'Calculator' is present (in AppBar and BottomNavigationBar).
    expect(find.text('Calculator'), findsNWidgets(2));

    // Verify that the bottom navigation bar has the correct items.
    // 'History' shows up in BottomNavBar AND in the CalculatorScreen body as a header.
    expect(find.text('History'), findsNWidgets(2));

    // 'Settings' shows up in BottomNavBar. The one in SettingsScreen is Offstage, so it is skipped.
    expect(find.text('Settings'), findsOneWidget);

    // Verify that we are on the calculator screen by default.
    expect(find.byIcon(Icons.calculate), findsOneWidget);
  });
}
