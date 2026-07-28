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
  testWidgets('locks source label, helper, and trailing-eye slot contracts',
      (tester) async {
    await tester.pumpWidget(_host(const SldsPasswordInput(
      label: 'Password',
      placeholder: 'Example',
      helperText: 'Help Text',
      width: 361,
      visibilitySemanticLabel: 'Toggle password visibility',
    )));
    expect(tester.getSize(find.byType(SldsInput)).width, 361);
    expect(tester.getSize(find.byType(AnimatedContainer)), const Size(361, 52));
    final label = tester.widget<Text>(find.text('Password')).style!;
    expect(label.fontSize, 16);
    expect(label.height, closeTo(20 / 16, .0001));
    final helper = tester.widget<Text>(find.text('Help Text')).style!;
    expect(helper.fontSize, 12);
    expect(helper.height, closeTo(16 / 12, .0001));
    // Figma leading/trailing input affordances are 16px (Icon Button Small),
    // distinct from the 36px info-button slot.
    expect(tester.getSize(find.byType(Icon)), const Size(16, 16));
  });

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
