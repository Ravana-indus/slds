import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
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
