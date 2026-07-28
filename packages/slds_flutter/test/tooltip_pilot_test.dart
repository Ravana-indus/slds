import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _app(Widget child) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: Center(child: child)),
      ),
    );

void main() {
  testWidgets('renders every Figma tooltip variant', (tester) async {
    for (final variant in SldsTooltipVariant.values) {
      await tester.pumpWidget(_app(SldsTooltip(
        title: 'Tooltip Title',
        description: 'Enter the description text',
        detail: '1 of 5',
        actionLabel: 'Action',
        onAction: () {},
        variant: variant,
      )));
      expect(find.byType(SldsTooltip), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('trigger opens an overlay with tap and keyboard activation',
      (tester) async {
    await tester.pumpWidget(_app(SldsTooltip(
      title: 'Tooltip Title',
      description: 'Enter the description text',
      trigger: const Text('Help'),
    )));
    expect(find.text('Tooltip Title'), findsNothing);
    await tester.tap(find.text('Help'));
    await tester.pump();
    expect(find.text('Tooltip Title'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(tester.takeException(), isNull);
  });

  testWidgets('localized direct panel does not overflow', (tester) async {
    await tester.pumpWidget(_app(const SldsTooltip(
      title: 'உதவிக் குறிப்பு',
      description: 'ඔබගේ කාර්යය සම්පූර්ණ කිරීමට මෙම උපදෙස් භාවිතා කරන්න.',
    )));
    expect(tester.takeException(), isNull);
  });

  testWidgets('locks live Tooltip text styles including action label',
      (tester) async {
    await tester.pumpWidget(_app(SldsTooltip(
      title: 'Tooltip Title',
      description: 'Enter the description text',
      detail: '1 of 5',
      actionLabel: 'Action',
      onAction: () {},
      variant: SldsTooltipVariant.action,
    )));
    final title = tester.widget<Text>(find.text('Tooltip Title')).style!;
    final description =
        tester.widget<Text>(find.text('Enter the description text')).style!;
    final action = tester.widget<Text>(find.text('Action')).style!;
    expect(title.fontSize, 18);
    expect(title.height, closeTo(24 / 18, .0001));
    expect(description.fontSize, 11);
    expect(description.height, closeTo(20 / 11, .0001));
    expect(action.fontSize, 14);
    expect(action.height, closeTo(24 / 14, .0001));
  });
}
