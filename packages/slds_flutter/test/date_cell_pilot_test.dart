import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks the Figma 40px date cell and 14/22 day label',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SldsDateCell(label: '03', onSelected: () {}),
        ),
      ),
    ));
    expect(tester.getSize(find.byType(SldsDateCell)), const Size(40, 40));
    final text = tester.widget<Text>(find.text('03')).style!;
    expect(text.fontSize, 14);
    expect(text.height, closeTo(22 / 14, .0001));
  });

  testWidgets(
      'renders every Figma date-cell state and only selects enabled cells',
      (tester) async {
    for (final state in SldsDateCellState.values) {
      var calls = 0;
      await tester.pumpWidget(MaterialApp(
          home: SldsTheme(
              data: SldsTokenSet.light(),
              child: Scaffold(
                  body: SldsDateCell(
                      label: '03',
                      state: state,
                      leftPanel: true,
                      rightPanel: true,
                      onSelected: () => calls++)))));
      await tester.tap(find.byType(SldsDateCell));
      expect(calls, state == SldsDateCellState.disabled ? 0 : 1);
      expect(tester.takeException(), isNull);
    }
  });
}
