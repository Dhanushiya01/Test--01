import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:learna/screens/reference_screen.dart';

void main() {
  testWidgets('reference screen lists verified sources and legal glossary',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ReferenceScreen()));

    expect(find.text('Verified legal references'), findsOneWidget);
    expect(find.text('The Constitution of India (Part III: Arts. 12–32; Arts. 226, 300A, 358–359)'),
        findsOneWidget);

    await tester.tap(find.text('Legal glossary'));
    await tester.pumpAndSettle();
    expect(find.text('Legal glossary'), findsWidgets);
    expect(find.text('Due process'), findsOneWidget);
    expect(find.text('Evidence'), findsOneWidget);
  });
}
