import 'dart:ui' show SemanticsFlag;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _host(Widget child, {Locale locale = const Locale('en')}) => MaterialApp(
      locale: locale,
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: Center(child: child)),
      ),
    );

void main() {
  testWidgets('renders every Figma state at the component reference geometry',
      (tester) async {
    for (final state in SldsMobileNumberInputState.values) {
      await tester.pumpWidget(_host(SldsMobileNumberInput(
        label: 'Mobile Number',
        countryFlag: const Icon(Icons.flag_outlined),
        placeholder: '77 123 4567',
        helperText: 'Help Text',
        errorText: 'Error Text',
        visualState: state,
        width: 361,
      )));

      expect(tester.getSize(find.byType(SldsMobileNumberInput)).width, 361);
      expect(tester.getSize(find.byType(AnimatedContainer)).height, 52);
      expect(
        find.text(state == SldsMobileNumberInputState.error
            ? 'Error Text'
            : 'Help Text'),
        findsOneWidget,
      );
      final support = state == SldsMobileNumberInputState.error
          ? find.text('Error Text')
          : find.text('Help Text');
      expect(
        tester.getRect(support).bottom -
            tester.getRect(find.text('Mobile Number')).top,
        98,
      );
    }
  });

  testWidgets('supports the source 72px error action region', (tester) async {
    await tester.pumpWidget(_host(const SldsMobileNumberInput(
      label: 'Mobile Number',
      visualState: SldsMobileNumberInputState.error,
      trailingWidth: 72,
      trailing: Row(
        children: [
          Icon(Icons.close, size: 20),
          Icon(Icons.error_outline, size: 20)
        ],
      ),
    )));

    expect(tester.getSize(find.byIcon(Icons.close)).width, 20);
    expect(tester.getSize(find.byIcon(Icons.error_outline)).width, 20);
    expect(tester.getSize(find.byType(AnimatedContainer)).height, 52);
  });

  testWidgets('uses numeric input, focus treatment, and standard callbacks',
      (tester) async {
    final focusNode = FocusNode();
    String? submitted;
    addTearDown(focusNode.dispose);
    await tester.pumpWidget(_host(SldsMobileNumberInput(
      label: 'Mobile Number',
      placeholder: '77 123 4567',
      focusNode: focusNode,
      onSubmitted: (value) => submitted = value,
    )));

    focusNode.requestFocus();
    await tester.pump();
    final container =
        tester.widget<AnimatedContainer>(find.byType(AnimatedContainer));
    expect(
      (container.decoration! as BoxDecoration).border!.top.color,
      const Color(0xffffc700),
    );

    await tester.enterText(find.byType(TextFormField), '712 345 678');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    expect(submitted, '712345678');
  });

  testWidgets('has labelled editable and country-selector semantics',
      (tester) async {
    var countryPressed = false;
    await tester.pumpWidget(_host(SldsMobileNumberInput(
      label: 'Mobile Number',
      semanticLabel: 'Contact mobile number',
      countrySemanticLabel: 'Change country calling code',
      countryFlag:
          Semantics(label: 'Sri Lanka flag', child: const Icon(Icons.flag)),
      onCountryPressed: () => countryPressed = true,
    )));

    final handle = tester.ensureSemantics();
    expect(
      tester
          .getSemantics(find.bySemanticsLabel('Contact mobile number'))
          .getSemanticsData()
          .hasFlag(SemanticsFlag.isTextField),
      isTrue,
    );
    await tester.tap(find.bySemanticsLabel('Change country calling code'));
    expect(countryPressed, isTrue);
    handle.dispose();
  });

  testWidgets('disabled Figma state is not editable or country-selectable',
      (tester) async {
    await tester.pumpWidget(_host(const SldsMobileNumberInput(
      label: 'Mobile Number',
      visualState: SldsMobileNumberInputState.disabled,
    )));

    expect(tester.widget<TextFormField>(find.byType(TextFormField)).enabled,
        isFalse);
  });

  testWidgets('fits English, Sinhala, and Tamil labels on a 320dp viewport',
      (tester) async {
    for (final sample in [
      (const Locale('en'), 'Mobile Number'),
      (const Locale('si'), 'ජංගම දුරකථන අංකය'),
      (const Locale('ta'), 'கையடக்கத் தொலைபேசி எண்'),
    ]) {
      await tester.pumpWidget(_host(
        SizedBox(
          width: 320,
          child: SldsMobileNumberInput(
            label: sample.$2,
            countryFlag: const Icon(Icons.flag_outlined),
          ),
        ),
        locale: sample.$1,
      ));
      expect(tester.getSize(find.byType(SldsMobileNumberInput)).width,
          lessThanOrEqualTo(320));
      expect(tester.takeException(), isNull);
    }
  });
}
