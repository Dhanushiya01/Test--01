import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:learna/app/learna_app.dart';
import 'package:learna/data/official_legal_sources.dart';
import 'package:learna/data/student_rights_module.dart';
import 'package:learna/screens/student_rights_screen.dart';

void main() {
  test('module covers all seven required areas with verified sources', () {
    expect(
      StudentRightsModule.all.map((right) => right.id).toList(),
      [
        'right-to-education',
        'equality-before-law',
        'dignity-and-harassment',
        'privacy-and-personal-data',
        'safety-and-anti-ragging',
        'non-discrimination-and-inclusion',
        'access-to-grievance-procedures',
      ],
    );

    for (final right in StudentRightsModule.all) {
      expect(right.explanation, isNotEmpty, reason: right.id);
      expect(right.keyPoints.length, greaterThanOrEqualTo(3), reason: right.id);
      expect(right.exampleBody, isNotEmpty, reason: right.id);
      expect(right.rightsYouCanExpect, isNotEmpty, reason: right.id);
      expect(right.responsibilities, isNotEmpty, reason: right.id);
      expect(right.provisions, isNotEmpty, reason: right.id);
      expect(right.grievancePath, isNotEmpty, reason: right.id);
      expect(right.takeaways.length, greaterThanOrEqualTo(3), reason: right.id);
      expect(right.sources, isNotEmpty, reason: right.id);

      for (final source in right.sources) {
        expect(source.url, startsWith('https://'), reason: source.id);
      }
      for (final provision in right.provisions) {
        for (final sourceId in provision.sourceIds) {
          expect(OfficialLegalSources.byId.containsKey(sourceId), isTrue,
              reason: 'Unknown source $sourceId in ${right.id}');
        }
      }
    }
  });

  testWidgets('chapter detail renders sections and official references',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: StudentRightsScreen()));

    expect(find.text('Your rights, in plain English'), findsOneWidget);
    expect(find.text('Dignity and Freedom from Harassment'), findsOneWidget);

    await tester.tap(find.text('Dignity and Freedom from Harassment'));
    await tester.pumpAndSettle();

    expect(find.text('Dignity and Freedom from Harassment'), findsOneWidget);
    expect(find.text('In simple terms'), findsOneWidget);
    expect(find.text('See it in everyday life'), findsOneWidget);
    expect(find.text('Verified legal provisions'), findsOneWidget);
    expect(find.text('How to seek help'), findsOneWidget);
    expect(find.text('Official references'), findsOneWidget);
    expect(find.textContaining('Vishaka and Ors. v. State of Rajasthan'),
        findsOneWidget);
  });

  testWidgets('Home banner opens Student Rights module', (tester) async {
    await tester.pumpWidget(const LearnaApp());

    expect(find.text('Student Rights module'), findsWidgets);
    await tester.tap(find.text('Open Student Rights'));
    await tester.pumpAndSettle();

    expect(find.text('Your rights, in plain English'), findsOneWidget);
  });
}
