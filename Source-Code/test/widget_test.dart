import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:learna/app/learna_app.dart';

void main() {
  testWidgets('shows four bottom navigation destinations', (tester) async {
    await tester.pumpWidget(const LearnaApp());

    expect(find.text('Learna'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Topics'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Reference'), findsOneWidget);

    await tester.tap(find.text('Topics'));
    await tester.pumpAndSettle();
    expect(find.text('Legal awareness topics coming soon.'), findsOneWidget);
  });
}
