import 'dart:ui' show SemanticsAction;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget host(Widget child) => MaterialApp(
    home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: Center(child: child))));

void main() {
  testWidgets('matches the Figma size and Plus icon-slot scaling contract',
      (tester) async {
    const expected = {
      SldsButtonSize.small: (28.0, 16.0),
      SldsButtonSize.medium: (36.0, 20.0),
      SldsButtonSize.large: (48.0, 24.0),
      SldsButtonSize.extraLarge: (56.0, 24.0),
    };
    for (final size in SldsButtonSize.values) {
      await tester.pumpWidget(host(SldsIconButton(
        icon: const SldsIconButtonPlusIcon(),
        semanticLabel: 'Add item',
        onPressed: () {},
        size: size,
      )));
      await tester.pumpAndSettle();
      final contract = expected[size]!;
      expect(tester.getSize(find.byType(AnimatedContainer)),
          Size.square(contract.$1));
      expect(tester.getSize(find.byType(FittedBox)), Size.square(contract.$2));
    }
  });

  testWidgets('covers all 96 Figma combinations', (tester) async {
    await tester.pumpWidget(host(Wrap(children: [
      for (final variant in SldsButtonVariant.values)
        for (final size in SldsButtonSize.values)
          for (final state in SldsButtonState.values)
            SldsIconButton(
                icon: const Icon(Icons.add),
                semanticLabel: '${variant.name}-${size.name}-${state.name}',
                onPressed: () {},
                variant: variant,
                size: size,
                visualState: state)
    ])));
    expect(find.byType(SldsIconButton), findsNWidgets(96));
  });
  testWidgets('has an accessible name and keyboard activation', (tester) async {
    var count = 0;
    await tester.pumpWidget(host(SldsIconButton(
        icon: const ExcludeSemantics(child: Icon(Icons.add)),
        semanticLabel: 'Add item',
        onPressed: () => count++)));
    final handle = tester.ensureSemantics();
    final node = tester.getSemantics(find.byType(SldsIconButton));
    expect(node.label, 'Add item');
    expect(node.getSemanticsData().hasAction(SemanticsAction.tap), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(count, 2);
    handle.dispose();
  });

  testWidgets('disabled and forced-focus states preserve their contract', (
    tester,
  ) async {
    var count = 0;
    await tester.pumpWidget(host(Column(children: [
      const SldsIconButton(
        icon: Icon(Icons.add),
        semanticLabel: 'Disabled action',
        onPressed: null,
      ),
      SldsIconButton(
        icon: const Icon(Icons.add),
        semanticLabel: 'Destructive action',
        onPressed: () => count++,
        variant: SldsButtonVariant.destructive,
        visualState: SldsButtonState.focus,
      ),
    ])));

    await tester.tap(find.bySemanticsLabel('Disabled action'));
    expect(count, 0);

    final focusedContainer = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer).last,
    );
    final decoration = focusedContainer.decoration! as BoxDecoration;
    expect(decoration.boxShadow, isNotEmpty);
  });
}
