import 'dart:ui' show SemanticsAction;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _host(Widget child, {SldsTokenSet? tokens}) => MaterialApp(
      home: SldsTheme(
        data: tokens ?? SldsTokenSet.light(),
        child: Scaffold(body: Center(child: child)),
      ),
    );

void main() {
  testWidgets('matches the Figma visual geometry, text, and icon slots by size',
      (tester) async {
    const expected = {
      SldsButtonSize.small: (28.0, 14.0, 24.0, 16.0),
      SldsButtonSize.medium: (36.0, 16.0, 20.0, 20.0),
      SldsButtonSize.large: (48.0, 18.0, 24.0, 20.0),
      SldsButtonSize.extraLarge: (56.0, 18.0, 24.0, 24.0),
    };
    for (final size in SldsButtonSize.values) {
      await tester.pumpWidget(_host(SldsButton.label(
        label: 'Button',
        onPressed: () {},
        size: size,
        leading: const SldsButtonCaretIcon(
          direction: SldsButtonCaretDirection.leading,
        ),
        trailing: const SldsButtonCaretIcon(
          direction: SldsButtonCaretDirection.trailing,
        ),
      )));
      await tester.pumpAndSettle();
      final contract = expected[size]!;
      final visual = find.descendant(
        of: find.byType(SldsButton),
        matching: find.byType(AnimatedContainer),
      );
      expect(tester.getSize(visual).height, contract.$1);
      final text = tester.widget<Text>(find.text('Button'));
      expect(text.style?.fontSize, contract.$2);
      expect(text.style?.height, closeTo(contract.$3 / contract.$2, .0001));
      expect(tester.getSize(find.byType(FittedBox).first),
          Size.square(contract.$4));
    }
  });

  testWidgets('renders every Figma-approved variant, size, and state', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        SingleChildScrollView(
          child: Column(
            children: [
              for (final variant in SldsButtonVariant.values)
                for (final size in SldsButtonSize.values)
                  for (final state in SldsButtonState.values)
                    SldsButton.label(
                      label: '${variant.name}-${size.name}-${state.name}',
                      onPressed: () {},
                      variant: variant,
                      size: size,
                      visualState: state,
                    ),
            ],
          ),
        ),
      ),
    );

    expect(find.byType(SldsButton), findsNWidgets(96));
    for (final variant in SldsButtonVariant.values) {
      for (final size in SldsButtonSize.values) {
        for (final state in SldsButtonState.values) {
          expect(
            find.text('${variant.name}-${size.name}-${state.name}'),
            findsOneWidget,
          );
        }
      }
    }
  });

  testWidgets('supports Tab focus plus Enter and Space activation', (
    tester,
  ) async {
    var activations = 0;
    await tester.pumpWidget(
      _host(
        SldsButton.label(label: 'Continue', onPressed: () => activations++),
      ),
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(find.byType(AnimatedContainer), findsOneWidget);
    final focused = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer),
    );
    expect((focused.decoration! as BoxDecoration).boxShadow, isNotNull);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    expect(activations, 2);
  });

  testWidgets('disabled and loading buttons never activate', (tester) async {
    var activations = 0;
    await tester.pumpWidget(
      _host(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SldsButton.label(
              label: 'Disabled',
              onPressed: () => activations++,
              visualState: SldsButtonState.disabled,
            ),
            SldsButton.label(
              label: 'Loading',
              onPressed: () => activations++,
              visualState: SldsButtonState.loading,
            ),
          ],
        ),
      ),
    );
    await tester.tap(find.text('Disabled'));
    await tester.tap(find.text('Loading'));
    expect(activations, 0);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets(
    'provides button semantics, accessible name, and labelled icons',
    (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        _host(
          SldsButton.label(
            label: 'Continue',
            semanticLabel: 'Continue to secure application',
            onPressed: () {},
            leading: Semantics(
              label: 'Back',
              child: Icon(Icons.arrow_back),
            ),
            trailing: Semantics(
              label: 'Forward',
              child: Icon(Icons.arrow_forward),
            ),
          ),
        ),
      );
      final button = tester.getSemantics(find.byType(SldsButton));
      expect(button.label, startsWith('Continue to secure application'));
      expect(button.getSemanticsData().hasAction(SemanticsAction.tap), isTrue);
      expect(button.label, contains('Back'));
      expect(button.label, contains('Forward'));
      handle.dispose();
    },
  );

  testWidgets(
    'supports English, Sinhala, Tamil, short and long labels in all token modes',
    (tester) async {
      const labels = [
        'Continue',
        'Continue to secure application',
        'ඉදිරියට යන්න',
        'ආරක්ෂිත අයදුම්පත වෙත ඉදිරියට යන්න',
        'தொடர்க',
        'பாதுகாப்பான விண்ணப்பத்திற்கு தொடர்க',
      ];
      for (final tokens in [
        SldsTokenSet.light(),
        SldsTokenSet.dark(),
        SldsTokenSet.highContrast(),
        SldsTokenSet.light(reducedMotion: true),
      ]) {
        await tester.pumpWidget(
          _host(
            Wrap(
              children: [
                for (final label in labels)
                  SldsButton.label(label: label, onPressed: () {}),
              ],
            ),
            tokens: tokens,
          ),
        );
        for (final label in labels) expect(find.text(label), findsOneWidget);
      }
    },
  );

  testWidgets('reduced-motion token mode removes Button transitions', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        SldsButton.label(label: 'Continue', onPressed: () {}),
        tokens: SldsTokenSet.light(reducedMotion: true),
      ),
    );
    expect(
      tester.widget<AnimatedContainer>(find.byType(AnimatedContainer)).duration,
      Duration.zero,
    );
  });
}
