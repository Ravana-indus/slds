import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks Figma control and check/minus mark slots by size',
      (tester) async {
    const expected = {
      SldsCheckboxSize.defaultSize: (16.0, 12.0),
      SldsCheckboxSize.large: (24.0, 18.0),
    };
    for (final size in SldsCheckboxSize.values) {
      for (final indeterminate in [false, true]) {
        await tester.pumpWidget(MaterialApp(
          home: SldsTheme(
            data: SldsTokenSet.light(),
            child: Scaffold(
              body: SldsCheckbox(
                value: true,
                indeterminate: indeterminate,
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
        final mark = find.byWidgetPredicate(
          (widget) =>
              widget is CustomPaint &&
              widget.painter.runtimeType.toString().contains('CheckboxMark'),
        );
        expect(tester.getSize(mark), Size.square(contract.$2));
      }
    }
  });

  testWidgets(
      'renders every Figma Checkbox size, value, indeterminate, focus and disabled combination',
      (tester) async {
    for (final size in SldsCheckboxSize.values) {
      for (final checked in [false, true]) {
        for (final indeterminate in [false, true]) {
          for (final focused in [false, true]) {
            for (final disabled in [false, true]) {
              await tester.pumpWidget(MaterialApp(
                  home: SldsTheme(
                      data: SldsTokenSet.light(),
                      child: Scaffold(
                          body: SldsCheckbox(
                        value: checked,
                        indeterminate: indeterminate,
                        size: size,
                        focused: focused,
                        onChanged: disabled ? null : (_) {},
                        label: 'Accept terms',
                      )))));
              expect(find.byType(SldsCheckbox), findsOneWidget);
              expect(tester.takeException(), isNull);
            }
          }
        }
      }
    }
  });
}
