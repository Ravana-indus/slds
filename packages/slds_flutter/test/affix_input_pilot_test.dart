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
      final support = state == SldsAffixInputState.error
          ? find.text('Error Text')
          : find.text('Help Text');
      expect(
          tester.getRect(support).bottom -
              tester.getRect(find.text('Input')).top,
          98);
      expect(find.text('LKR'), findsOneWidget);
      expect(find.text('KG'), findsOneWidget);
      expect(tester.getSize(find.byType(AnimatedContainer)).height, 52);
    }
  });

  testWidgets('uses the Figma text styles and intrinsic affix insets',
      (tester) async {
    await tester.pumpWidget(_host(const SldsAffixInput(
      label: 'Input',
      prefix: 'LKR',
      suffix: 'KG',
      placeholder: '0000',
      helperText: 'Help Text',
      width: 361,
    )));

    final input = tester.getRect(find.byType(AnimatedContainer));
    final prefix = tester.getRect(find.text('LKR'));
    final suffix = tester.getRect(find.text('KG'));
    final prefixText = tester.widget<Text>(find.text('LKR'));
    final suffixText = tester.widget<Text>(find.text('KG'));
    expect(prefix.left, closeTo(input.left + 13, 0.01));
    expect(suffix.right, closeTo(input.right - 13, 0.01));
    expect(prefixText.style!.fontSize, 16);
    expect(prefixText.style!.height, 1.25);
    expect(suffixText.style!.fontSize, 16);
    expect(suffixText.style!.height, 1.25);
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
