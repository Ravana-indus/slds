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
  testWidgets('renders Figma states and segmented masks at 361dp',
      (tester) async {
    for (final state in SldsMaskedInputState.values) {
      await tester.pumpWidget(_host(SldsMaskedInput(
        label: 'Input',
        leadingMask: 'http://',
        trailingMask: '.com',
        placeholder: 'slds',
        helperText: 'Help Text',
        errorText: 'Error Text',
        visualState: state,
        width: 361,
      )));
      expect(tester.getSize(find.byType(SldsMaskedInput)).width, 361);
      expect(find.text('http://'), findsOneWidget);
      expect(find.text('.com'), findsOneWidget);
      expect(tester.getSize(find.byType(AnimatedContainer)).height, 52);
      final support = state == SldsMaskedInputState.error
          ? find.text('Error Text')
          : find.text('Help Text');
      expect(
        tester.getRect(support).bottom - tester.getRect(find.text('Input')).top,
        98,
      );
    }
  });

  testWidgets('keeps source mask insets and 16/20 text', (tester) async {
    await tester.pumpWidget(_host(const SldsMaskedInput(
      label: 'Input',
      leadingMask: 'http://',
      trailingMask: '.com',
      placeholder: 'slds',
      width: 361,
    )));
    final field = tester.getRect(find.byType(AnimatedContainer));
    final leading = tester.getRect(find.text('http://'));
    final trailing = tester.getRect(find.text('.com'));
    final leadingText = tester.widget<Text>(find.text('http://'));
    final trailingText = tester.widget<Text>(find.text('.com'));
    expect(leading.left, closeTo(field.left + 12, 0.01));
    expect(trailing.right, closeTo(field.right - 12, 0.01));
    expect(leadingText.style!.fontSize, 16);
    expect(leadingText.style!.height, 1.25);
    expect(trailingText.style!.fontSize, 16);
    expect(trailingText.style!.height, 1.25);
  });

  testWidgets('forwards editable form input and fits a 320dp parent',
      (tester) async {
    String? submitted;
    await tester.pumpWidget(_host(SizedBox(
      width: 320,
      child: SldsMaskedInput(
        label: 'URL',
        leadingMask: 'http://',
        trailingMask: '.com',
        onSubmitted: (value) => submitted = value,
        textInputAction: TextInputAction.done,
      ),
    )));
    expect(tester.getSize(find.byType(SldsMaskedInput)).width,
        lessThanOrEqualTo(320));
    await tester.enterText(find.byType(TextFormField), 'slds');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    expect(submitted, 'slds');
    expect(tester.takeException(), isNull);
  });
}
