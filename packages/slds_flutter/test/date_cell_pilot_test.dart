import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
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
