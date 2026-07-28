import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks level-four source geometry and icon slot', (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 200));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SldsInPageNavigation(
            label: 'Heading 3',
            level: SldsInPageNavigationLevel.four,
            state: SldsInPageNavigationState.selected,
            trailing: const Icon(Icons.chevron_right, size: 72),
            onPressed: () {},
          ),
        ),
      ),
    ));
    expect(tester.getSize(find.byType(Container)), const Size(368, 24));
    final style = tester.widget<Text>(find.text('Heading 3')).style!;
    expect(style.fontSize, 12);
    expect(style.height, closeTo(16 / 12, .0001));
    expect(find.byType(FittedBox), findsOneWidget);
  });

  testWidgets('locks level-specific source heights and level-two divider',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 300));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: Column(
            children: [
              SldsInPageNavigation(
                label: 'Level one',
                level: SldsInPageNavigationLevel.one,
                onPressed: () {},
              ),
              SldsInPageNavigation(
                label: 'Level two',
                number: '2.1',
                level: SldsInPageNavigationLevel.two,
                state: SldsInPageNavigationState.selected,
                onPressed: () {},
              ),
              SldsInPageNavigation(
                label: 'Level three',
                number: '2.1.2',
                level: SldsInPageNavigationLevel.three,
                state: SldsInPageNavigationState.hover,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    ));

    final navigationItems = find.byWidgetPredicate(
      (widget) =>
          widget is ConstrainedBox && widget.constraints.maxWidth == 368,
    );
    expect(tester.getSize(navigationItems.at(0)), const Size(368, 60));
    expect(tester.getSize(navigationItems.at(1)), const Size(368, 46));
    expect(tester.getSize(navigationItems.at(2)), const Size(368, 36));
    expect(
      find.descendant(
        of: navigationItems.at(1),
        matching: find.byType(Container),
      ),
      findsNWidgets(2),
    );
    final style = tester.widget<Text>(find.text('Level one')).style!;
    expect(style.fontSize, 18);
    expect(style.height, closeTo(28 / 18, .0001));
  });

  testWidgets('clamps source width to a narrow parent', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 100));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SldsInPageNavigation(
            label: 'Narrow parent',
            level: SldsInPageNavigationLevel.one,
            onPressed: () {},
          ),
        ),
      ),
    ));

    expect(tester.takeException(), isNull);
    expect(
      tester.getSize(
        find.byWidgetPredicate(
          (widget) => widget is SizedBox && widget.width == double.infinity,
        ),
      ),
      const Size(320, 60),
    );
  });
}
