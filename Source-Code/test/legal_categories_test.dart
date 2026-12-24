import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:learna/data/legal_categories.dart';
import 'package:learna/screens/home_screen.dart';
import 'package:learna/screens/legal_categories_screen.dart';

void main() {
  const expectedTitles = <String>[
    'Student Rights',
    'Fundamental Rights',
    'Consumer Rights',
    'Women and Child Rights',
    'Cyber Safety and Digital Rights',
    'Education Laws',
    'Workplace Rights',
    'Legal Awareness and Responsibilities',
    'Women Safety',
    'Anti-Ragging',
  ];

  group('LegalCategories', () {
    test('contains all required categories with complete metadata', () {
      final ids = <String>{};
      for (final category in LegalCategories.all) {
        expect(ids.add(category.id), isTrue, reason: 'Duplicate id: ${category.id}');
        expect(category.title.trim().isNotEmpty, isTrue);
        expect(category.description.trim().isNotEmpty, isTrue);
        expect(category.topicIds.length, greaterThanOrEqualTo(3));
        expect(LegalCategories.topicsFor(category).length,
            category.topicIds.length,
            reason: 'Unresolved topic in ${category.title}');
        expect(LegalCategories.byId(category.id), category);
      }
      expect(LegalCategories.all.map((c) => c.title).toList(), expectedTitles);
    });

    test('icons are distinct across categories', () {
      final icons = LegalCategories.all.map((c) => c.icon.codePoint).toSet();
      expect(icons.length, LegalCategories.all.length);
    });
  });

  testWidgets('category list opens category topics', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LegalCategoriesScreen()));

    for (final title in expectedTitles) {
      expect(find.text(title), findsOneWidget);
    }
    expect(find.text('Explore by category'), findsOneWidget);

    await tester.tap(find.text('Education Laws'));
    await tester.pumpAndSettle();

    expect(find.text('Learning topics'), findsOneWidget);
    expect(find.text('Inclusive Education and Support'), findsOneWidget);
  });

  testWidgets('home shows legal categories shortcut', (tester) async {
    var opened = 0;
    await tester.pumpWidget(MaterialApp(
      home: HomeScreen(onOpenCategories: () => opened++),
    ));

    expect(find.text('Legal categories'), findsOneWidget);
    expect(find.text('View all'), findsOneWidget);

    await tester.tap(find.text('View all'));
    expect(opened, 1);
  });
}
