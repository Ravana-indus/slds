import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks Figma height and label typography in both variants',
      (tester) async {
    for (final selected in [false, true]) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsCheckButton(
              label: 'Button',
              selected: selected,
              onChanged: (_) {},
            ),
          ),
        ),
      ));
      expect(tester.getSize(find.byType(SldsCheckButton)).height, 42);
      final style = tester.widget<Text>(find.text('Button')).style!;
      expect(style.fontSize, 16);
      expect(style.height, closeTo(26 / 16, .0001));
    }
  });

  testWidgets('reports selected state and toggles its controlled callback',
      (tester) async {
    bool? next;
    await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
            data: SldsTokenSet.light(),
            child: Scaffold(
                body: SldsCheckButton(
                    label: 'විකල්පය',
                    selected: false,
                    onChanged: (value) => next = value)))));
    await tester.tap(find.byType(SldsCheckButton));
    expect(next, isTrue);
    expect(tester.takeException(), isNull);
  });
}
