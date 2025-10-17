// Basic Flutter widget test for Coffee Shop app
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:coffee_shop/main.dart';

void main() {
  testWidgets('App starts successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: CoffeeShopApp()));

    // Verify that the splash screen loads initially
    await tester.pumpAndSettle();

    // The app should not crash and should load successfully
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
