import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders every Figma error-state type responsively',
      (tester) async {
    for (final type in SldsErrorStateType.values) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SizedBox(
              width: 320,
              child: SldsErrorState(
                type: type,
                illustration: const Icon(Icons.error_outline, size: 120),
                title: 'සේවාව ලබා ගත නොහැක',
                description: 'කරුණාකර පසුව නැවත උත්සාහ කරන්න.',
                action: SldsButton.label(label: 'මුල් පිටුව', onPressed: () {}),
              ),
            ),
          ),
        ),
      ));
      expect(find.text('සේවාව ලබා ගත නොහැක'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
