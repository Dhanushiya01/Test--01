import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:learna/screens/search_screen.dart';
import 'package:learna/services/legal_search.dart';

void main() {
  group('LegalSearch', () {
    test('returns topics, definitions and categories for ragging', () {
      final results = LegalSearch.search('ragging');
      expect(results.map((r) => r.id), contains('topic:anti-ragging-basics'));
      expect(results.map((r) => r.id), contains('definition:Ragging'));
      expect(results.map((r) => r.id), contains('category:anti-ragging'));
    });

    test('finds definitions, rights and responsibilities', () {
      expect(
        LegalSearch.search('due process').map((r) => r.id),
        contains('definition:Due process'),
      );
      expect(
        LegalSearch.search('responsibilities').any((r) => r.kind.name == 'topic'),
        isTrue,
      );
      expect(
        LegalSearch.search('student rights').map((r) => r.id),
        contains('category:student-rights'),
      );
    });

    test('empty and unknown queries behave predictably', () {
      expect(LegalSearch.search(''), isEmpty);
      expect(LegalSearch.search('   '), isEmpty);
      expect(LegalSearch.search('zzzznotarealterm'), isEmpty);
    });

    test('provides suggestions', () {
      expect(LegalSearch.suggestions(''), isNotEmpty);
      expect(LegalSearch.suggestions('rag'), isNotEmpty);
      expect(
        LegalSearch.suggestions('rag').any((s) => s.toLowerCase().contains('rag')),
        isTrue,
      );
    });
  });

  testWidgets('shows suggestions, live results, empty state and clear button',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SearchScreen()));

    expect(find.text('Suggested searches'), findsOneWidget);
    expect(find.byTooltip('Clear search'), findsNothing);

    await tester.enterText(find.byType(TextField), 'ragging');
    await tester.pumpAndSettle();

    expect(find.text('Results'), findsOneWidget);
    expect(find.text('Anti-Ragging: What Counts as Ragging'), findsOneWidget);
    expect(find.byTooltip('Clear search'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();

    expect(find.text('Suggested searches'), findsOneWidget);
    expect(find.text('Anti-Ragging: What Counts as Ragging'), findsNothing);

    await tester.enterText(find.byType(TextField), 'zzzznotarealterm');
    await tester.pumpAndSettle();

    expect(find.text('No results found'), findsOneWidget);
    expect(find.text('Clear search'), findsWidgets);
  });

  testWidgets('shows related topics for matching topic results', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SearchScreen()));

    await tester.enterText(find.byType(TextField), 'ragging');
    await tester.pumpAndSettle();

    expect(find.text('Related topics'), findsOneWidget);
    expect(find.byType(ActionChip), findsWidgets);
  });

  testWidgets('tapping a definition result shows its explanation', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SearchScreen()));

    await tester.enterText(find.byType(TextField), 'due process');
    await tester.pumpAndSettle();

    await tester.tap(find.text('Due process').last);
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Fundamental Rights'), findsWidgets);
    expect(find.text('Close'), findsOneWidget);
  });
}
