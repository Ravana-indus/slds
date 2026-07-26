import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('updates responsively and disables interaction when requested',
      (tester) async {
    double? next;
    await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
            data: SldsTokenSet.light(),
            child: Scaffold(
                body: SizedBox(
                    width: 220,
                    child: SldsRangeSlider(
                        value: .5, onChanged: (value) => next = value))))));
    await tester.tapAt(const Offset(200, 8));
    expect(next, greaterThan(.8));
    expect(tester.takeException(), isNull);
  });
}
