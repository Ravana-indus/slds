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
  testWidgets('renders every Figma state at 361dp', (tester) async {
    for (final state in SldsPasswordInputState.values) {
      await tester.pumpWidget(_host(SldsPasswordInput(
        label: 'Password',
        visibilitySemanticLabel: 'Toggle password visibility',
        placeholder: 'Example',
        helperText: 'Help Text',
        errorText: 'Error Text',
        visualState: state,
        width: 361,
      )));
      expect(tester.getSize(find.byType(SldsInput)).width, 361);
      expect(tester.getSize(find.byType(AnimatedContainer)).height, 52);
    }
  });

  testWidgets('toggles actual password obfuscation', (tester) async {
    await tester.pumpWidget(_host(const SldsPasswordInput(
      label: 'Password',
      visibilitySemanticLabel: 'Toggle password visibility',
    )));
    expect(tester.widget<EditableText>(find.byType(EditableText)).obscureText,
        isTrue);
    await tester.tap(find.bySemanticsLabel('Toggle password visibility'));
    await tester.pump();
    expect(tester.widget<EditableText>(find.byType(EditableText)).obscureText,
        isFalse);
  });

  testWidgets('does not expose an enabled toggle when disabled',
      (tester) async {
    await tester.pumpWidget(_host(const SldsPasswordInput(
      label: 'Password',
      visibilitySemanticLabel: 'Toggle password visibility',
      visualState: SldsPasswordInputState.disabled,
    )));
    expect(tester.widget<TextFormField>(find.byType(TextFormField)).enabled,
        isFalse);
  });
}
