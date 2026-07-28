import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks Figma radio control and selected-dot geometry',
      (tester) async {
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
      final dot = find.descendant(
        of: find.byType(SldsRadio<int>),
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is Container &&
              widget.decoration is BoxDecoration &&
              (widget.decoration! as BoxDecoration).shape == BoxShape.circle,
        ),
      );
      expect(tester.getSize(dot.last), Size.square(contract.$2));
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
