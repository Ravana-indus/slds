import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _host(Widget child) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: Center(child: child)),
      ),
    );

void main() {
  testWidgets('renders every Figma state with prefix and suffix at 361dp',
      (tester) async {
    for (final state in SldsAffixInputState.values) {
      await tester.pumpWidget(_host(SldsAffixInput(
        label: 'Input',
        prefix: 'LKR',
        suffix: 'KG',
        placeholder: '0000',
        helperText: 'Help Text',
        errorText: 'Error Text',
        width: 361,
        visualState: state,
      )));
      expect(tester.getSize(find.byType(SldsInput)).width, 361);
      expect(find.text('LKR'), findsOneWidget);
      expect(find.text('KG'), findsOneWidget);
      expect(tester.getSize(find.byType(AnimatedContainer)).height, 52);
    }
  });

  testWidgets('forwards form behavior to the editable value', (tester) async {
    String? submitted;
    await tester.pumpWidget(_host(SldsAffixInput(
      label: 'Input',
      prefix: 'LKR',
      suffix: 'KG',
      onSubmitted: (value) => submitted = value,
      textInputAction: TextInputAction.done,
    )));
    await tester.enterText(find.byType(TextFormField), '1200');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    expect(submitted, '1200');
  });

  testWidgets('uses available width instead of overflowing a phone',
      (tester) async {
    await tester.pumpWidget(_host(const SizedBox(
      width: 320,
      child: SldsAffixInput(label: 'Amount', prefix: 'LKR', suffix: 'KG'),
    )));
    expect(
        tester.getSize(find.byType(SldsInput)).width, lessThanOrEqualTo(320));
    expect(tester.takeException(), isNull);
  });
}
