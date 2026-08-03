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
  testWidgets('renders every Figma Text Input state at its reference geometry',
      (tester) async {
    for (final state in SldsInputState.values) {
      await tester.pumpWidget(_host(SldsInput(
        label: 'Email',
        placeholder: 'info@example.com',
        required: true,
        errorText: 'Error Text',
        helperText: 'Help Text',
        visualState: state,
        width: 361,
      )));

      expect(tester.getSize(find.byType(SldsInput)).width, 361);
      expect(tester.getSize(find.byType(AnimatedContainer)).height, 52);
      expect(
          find.text(state == SldsInputState.error ? 'Error Text' : 'Help Text'),
          findsOneWidget);
    }
  });

  testWidgets(
      'compact size matches the Figma 32px field with caption-scale text',
      (tester) async {
    for (final state in SldsInputState.values) {
      await tester.pumpWidget(_host(SldsInput(
        label: 'Email',
        placeholder: 'info@example.com',
        required: true,
        errorText: 'Error Text',
        helperText: 'Help Text',
        visualState: state,
        size: SldsInputSize.compact,
        width: 361,
      )));

      expect(tester.getSize(find.byType(AnimatedContainer)).height, 32);
    }

    // Figma keeps the label at caption-scale but the required marker at
    // body-scale in the compact field — an intentional mismatch, not a bug.
    await tester.pumpWidget(_host(const SldsInput(
      label: 'Email',
      required: true,
      size: SldsInputSize.compact,
      width: 361,
    )));
    final label = tester.widget<Text>(find.text('Email'));
    final marker = tester.widget<Text>(find.text('*'));
    expect(label.style?.fontSize, 12);
    expect(marker.style?.fontSize, 16);
  });

  testWidgets('uses actual focus as the default focused visual treatment',
      (tester) async {
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);
    await tester.pumpWidget(_host(SldsInput(
      label: 'Email',
      focusNode: focusNode,
      placeholder: 'info@example.com',
    )));

    focusNode.requestFocus();
    await tester.pump();

    final container =
        tester.widget<AnimatedContainer>(find.byType(AnimatedContainer));
    final decoration = container.decoration! as BoxDecoration;
    expect(decoration.border!.top.color, const Color(0xffffc700));
    expect(decoration.boxShadow, isNotNull);
  });

  testWidgets('exposes an accessible text-field name and labelled icons',
      (tester) async {
    await tester.pumpWidget(_host(SldsInput(
      label: 'Email',
      semanticLabel: 'Contact email address',
      leading:
          Semantics(label: 'Email account', child: Icon(Icons.star_border)),
      trailing:
          Semantics(label: 'More email information', child: Icon(Icons.info)),
    )));

    final handle = tester.ensureSemantics();
    expect(
      tester
          .getSemantics(find.bySemanticsLabel('Contact email address'))
          .getSemanticsData()
          .hasFlag(SemanticsFlag.isTextField),
      isTrue,
    );
    expect(find.bySemanticsLabel('Email account'), findsOneWidget);
    expect(find.bySemanticsLabel('More email information'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('renders and activates every Figma icon affordance',
      (tester) async {
    var infoPressed = false;
    await tester.pumpWidget(_host(SldsInput(
      label: 'Email',
      leading: const ExcludeSemantics(child: Icon(Icons.star_border)),
      trailing: const ExcludeSemantics(child: Icon(Icons.star_border)),
      showInfoButton: true,
      infoButtonSemanticLabel: 'Email information',
      onInfoPressed: () => infoPressed = true,
    )));

    expect(find.byIcon(Icons.star_border), findsNWidgets(2));
    expect(find.byIcon(Icons.info), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Email information'));
    expect(infoPressed, isTrue);
  });

  testWidgets('is unavailable in the Figma disabled state', (tester) async {
    await tester.pumpWidget(_host(const SldsInput(
      label: 'Email',
      visualState: SldsInputState.disabled,
    )));

    expect(tester.widget<TextFormField>(find.byType(TextFormField)).enabled,
        isFalse);
  });

  testWidgets(
      'supports English, Sinhala and Tamil labels without phone overflow',
      (tester) async {
    for (final sample in [
      (const Locale('en'), 'Email address'),
      (const Locale('si'), 'විද්‍යුත් තැපැල් ලිපිනය'),
      (const Locale('ta'), 'மின்னஞ்சல் முகவரி'),
    ]) {
      await tester.pumpWidget(_host(
        const SizedBox(width: 360, child: SldsInput(label: 'placeholder')),
        locale: sample.$1,
      ));
      await tester.pumpWidget(_host(
        SizedBox(width: 360, child: SldsInput(label: sample.$2)),
        locale: sample.$1,
      ));
      expect(
          tester.getSize(find.byType(SldsInput)).width, lessThanOrEqualTo(360));
      expect(tester.takeException(), isNull);
    }
  });
}
