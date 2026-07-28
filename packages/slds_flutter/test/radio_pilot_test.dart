import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets(
      'locks Figma radio control geometry and the selected check-mark size',
      (tester) async {
    // Figma's selected Radio shows a small check glyph inside a gold
    // outline ring, not a filled dot.
    const expected = {
      SldsRadioSize.defaultSize: (16.0, 6.0),
      SldsRadioSize.large: (20.0, 8.0),
    };
    for (final size in SldsRadioSize.values) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsRadio<int>(
              value: 1,
              groupValue: 1,
              size: size,
              onChanged: (_) {},
            ),
          ),
        ),
      ));
      await tester.pumpAndSettle();
      final contract = expected[size]!;
      expect(tester.getSize(find.byType(AnimatedContainer)),
          Size.square(contract.$1));
      expect(tester.widget<Icon>(find.byIcon(Icons.check)).size, contract.$2);
    }
  });

  testWidgets(
      'renders all Figma Radio size, selected, focus and disabled combinations',
      (tester) async {
    for (final size in SldsRadioSize.values) {
      for (final selected in [false, true]) {
        for (final focused in [false, true]) {
          for (final disabled in [false, true]) {
            await tester.pumpWidget(MaterialApp(
                home: SldsTheme(
                    data: SldsTokenSet.light(),
                    child: Scaffold(
                        body: SldsRadio<int>(
                      value: 1,
                      groupValue: selected ? 1 : 2,
                      size: size,
                      focused: focused,
                      onChanged: disabled ? null : (_) {},
                      label: 'Option',
                    )))));
            expect(find.byType(SldsRadio<int>), findsOneWidget);
            expect(tester.takeException(), isNull);
          }
        }
      }
    }
  });
}
