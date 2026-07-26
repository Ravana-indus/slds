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
    }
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
