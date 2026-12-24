import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:learna/app/learna_app.dart';

void main() {
  NavigationBar navBar(WidgetTester tester) =>
      tester.widget<NavigationBar>(find.byType(NavigationBar));

  testWidgets('tracks selected tab and returns to Home on back', (tester) async {
    await tester.pumpWidget(const LearnaApp());

    expect(navBar(tester).selectedIndex, 0);

    await tester.tap(find.descendant(
      of: find.byType(NavigationBar),
      matching: find.text('Bookmarks'),
    ));
    await tester.pumpAndSettle();

    expect(navBar(tester).selectedIndex, 3);
    expect(find.text('No bookmarks yet'), findsOneWidget);

    final popScope = tester.widget<PopScope>(find.byType(PopScope));
    expect(popScope.canPop, isFalse);
    popScope.onPopInvokedWithResult!(false, null);
    await tester.pump();

    expect(navBar(tester).selectedIndex, 0);
    expect(find.text('Welcome to Learna'), findsOneWidget);
    expect(
      tester.widget<PopScope>(find.byType(PopScope)).canPop,
      isTrue,
    );
  });

  testWidgets('Profile shows appearance settings and updates theme',
      (tester) async {
    await tester.pumpWidget(const LearnaApp());

    await tester.tap(find.descendant(
      of: find.byType(NavigationBar),
      matching: find.text('Profile'),
    ));
    await tester.pumpAndSettle();

    expect(navBar(tester).selectedIndex, 4);
    expect(find.text('Your Learna profile'), findsOneWidget);
    expect(find.text('Appearance'), findsOneWidget);

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();

    final context = tester.element(find.text('Your Learna profile'));
    expect(Theme.of(context).brightness, Brightness.dark);
  });

  testWidgets('Home quick link opens Reference and back returns to Home',
      (tester) async {
    await tester.pumpWidget(const LearnaApp());

    await tester.tap(find.text('Reference'));
    await tester.pumpAndSettle();

    expect(find.text('Concise legal reference coming soon.'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Learna'), findsOneWidget);
    expect(navBar(tester).selectedIndex, 0);
  });
}
