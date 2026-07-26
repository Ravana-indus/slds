import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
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
