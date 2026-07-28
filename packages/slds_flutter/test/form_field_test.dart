import 'dart:ui' show SemanticsAction;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget host(Widget child, {Locale locale = const Locale('en')}) => MaterialApp(
      locale: locale,
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: Center(child: child)),
      ),
    );

void main() {
  testWidgets('matches the Figma fieldset composition with related inputs', (
    tester,
  ) async {
    await tester.pumpWidget(host(_mailingAddress()));

    expect(find.text('Mailing Address'), findsOneWidget);
    expect(find.text('Street Address'), findsOneWidget);
    expect(find.text('City'), findsOneWidget);
    expect(find.byType(SldsInput), findsNWidgets(2));
  });

  testWidgets('exposes a labelled semantic group and a live error',
      (tester) async {
    await tester.pumpWidget(host(SldsFormField(
      label: 'Mailing Address',
      required: true,
      errorText: 'Complete every required address field',
      children: const [SizedBox(height: 48)],
    )));

    final handle = tester.ensureSemantics();
    final node = tester.getSemantics(
      find.bySemanticsLabel('Mailing Address, required'),
    );
    expect(node.label, contains('Mailing Address, required'));
    expect(node.getSemanticsData().hasAction(SemanticsAction.tap), isFalse);
    expect(find.text('Complete every required address field'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('allows Sinhala and Tamil legends to expand without clipping', (
    tester,
  ) async {
    for (final localeAndLabel in [
      (const Locale('si'), 'තැපැල් ලිපිනය'),
      (const Locale('ta'), 'அஞ்சல் முகவரி'),
    ]) {
      await tester.pumpWidget(host(
        SldsFormField(
          label: localeAndLabel.$2,
          width: 600,
          children: const [SizedBox(height: 48)],
        ),
        locale: localeAndLabel.$1,
      ));
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('clamps group and child fields to a phone-width parent', (
    tester,
  ) async {
    await tester
        .pumpWidget(host(SizedBox(width: 360, child: _mailingAddress())));

    expect(tester.getSize(find.byType(SldsFormField)).width,
        lessThanOrEqualTo(360));
    for (final input in tester.widgetList<SldsInput>(find.byType(SldsInput))) {
      expect(input.width, 536);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('uses Flutter form validation and submission APIs',
      (tester) async {
    String? submitted;
    final formKey = GlobalKey<FormState>();
    await tester.pumpWidget(host(Form(
      key: formKey,
      child: SldsInput(
        label: 'Reference number',
        validator: (value) =>
            value == null || value.isEmpty ? 'Required' : null,
        onSubmitted: (value) => submitted = value,
      ),
    )));

    expect(formKey.currentState!.validate(), isFalse);
    await tester.enterText(find.byType(TextFormField), 'SLDS-1');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    expect(submitted, 'SLDS-1');
    expect(formKey.currentState!.validate(), isTrue);
  });

  testWidgets('accepts a per-instance style without changing global tokens',
      (tester) async {
    await tester.pumpWidget(host(SldsFormField(
      label: 'Mailing Address',
      style: const SldsFormFieldStyle(
        backgroundColor: Color(0xffeef5ff),
        borderColor: Color(0xff0057b8),
        childSpacing: 12,
      ),
      children: const [SizedBox(height: 48), SizedBox(height: 48)],
    )));

    // The legend chip is also a DecoratedBox (for its rounded background);
    // the fieldset outline is the first one built.
    final decoration = tester
        .widget<DecoratedBox>(find.byType(DecoratedBox).first)
        .decoration as BoxDecoration;
    expect(decoration.color, const Color(0xffeef5ff));
    expect(decoration.border!.top.color, const Color(0xff0057b8));
  });
}

SldsFormField _mailingAddress() => SldsFormField(
      label: 'Mailing Address',
      width: 600,
      children: const [
        SldsInput(
          label: 'Street Address',
          placeholder: '123 Main Street',
          width: 536,
        ),
        SldsInput(label: 'City', placeholder: 'Colombo', width: 536),
      ],
    );
