import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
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
