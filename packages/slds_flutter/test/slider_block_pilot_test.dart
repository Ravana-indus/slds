import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets(
      'renders every Figma Slider Block state and activates enabled thumb',
      (tester) async {
    var calls = 0;
    for (final state in SldsSliderBlockState.values) {
      await tester.pumpWidget(MaterialApp(
          home: SldsTheme(
              data: SldsTokenSet.light(),
              child: Scaffold(
                  body: SldsSliderBlock(
                      visualState: state,
                      semanticLabel: 'Slider thumb',
                      onPressed: () => calls++)))));
      await tester.tap(find.byType(SldsSliderBlock));
    }
    expect(calls, SldsSliderBlockState.values.length - 1);
    expect(tester.takeException(), isNull);
  });
}
