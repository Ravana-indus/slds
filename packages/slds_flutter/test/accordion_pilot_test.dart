import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _app(Widget child, {Size size = const Size(432, 300)}) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
            body:
                SizedBox(width: size.width, height: size.height, child: child)),
      ),
    );

void main() {
  testWidgets('renders both Figma states at a mobile-safe width',
      (tester) async {
    for (final visualState in SldsAccordionVisualState.values) {
      await tester.pumpWidget(_app(
        SldsAccordion(
          title: 'Accordion Name',
          child: const Text('Content'),
          visualState: visualState,
          onChanged: (_) {},
        ),
        size: const Size(360, 300),
      ));
      expect(find.byType(SldsAccordion), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('reports semantics and supports tap and keyboard activation',
      (tester) async {
    var activationCount = 0;
    await tester.pumpWidget(_app(SldsAccordion(
      title: 'Accordion Name',
      child: const Text('Content'),
      onChanged: (_) => activationCount++,
    )));
    expect(find.bySemanticsLabel(RegExp('Accordion Name')), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(activationCount, 1);
    await tester.tap(find.bySemanticsLabel(RegExp('Accordion Name')));
    expect(activationCount, 2);
  });

  testWidgets('disabled and localized content remain accessible',
      (tester) async {
    await tester.pumpWidget(_app(
        const SldsAccordion(
          title: 'ඔබගේ පදිංචි අංශයේ නම',
          child: Text('உங்கள் வசிப்பிடப் பிரிவின் உள்ளடக்கம்'),
        ),
        size: Size(360, 300)));
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('ඔබගේ පදිංචි අංශයේ නම'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('locks the source state geometry, title style, and toggle slot',
      (tester) async {
    const content = SizedBox(height: 88, child: Text('Description'));
    await tester.pumpWidget(_app(
      SldsAccordion(
        title: 'Accordion Name',
        child: content,
        visualState: SldsAccordionVisualState.collapsed,
        onChanged: (_) {},
      ),
      size: const Size(432, 300),
    ));
    final accordionContainer = find.descendant(
      of: find.byType(SldsAccordion),
      matching: find.byType(AnimatedContainer),
    );
    expect(tester.getSize(accordionContainer), const Size(400, 44));

    await tester.pumpWidget(_app(
      SldsAccordion(
        title: 'Accordion Name',
        child: content,
        visualState: SldsAccordionVisualState.expanded,
        onChanged: (_) {},
      ),
      size: const Size(432, 300),
    ));
    expect(
      tester.getSize(
        find.descendant(
          of: find.byType(SldsAccordion),
          matching: find.byType(AnimatedContainer),
        ),
      ),
      const Size(400, 168),
    );
    final style = tester.widget<Text>(find.text('Accordion Name')).style!;
    expect(style.fontSize, 16);
    expect(style.height, 1.25);
    expect(
      find.descendant(
        of: find.byType(SldsAccordion),
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is SizedBox && widget.width == 36 && widget.height == 36,
        ),
      ),
      findsOneWidget,
    );
  });
}
