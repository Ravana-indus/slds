import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  Widget buildWidget({VoidCallback? onPressed}) => MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsBottomTabBar(
              selectedIndex: 0,
              pressedIndex: 4,
              items: [
                SldsBottomTabItem(
                  label: 'Home',
                  icon: const Icon(Icons.home),
                  onPressed: onPressed ?? () {},
                ),
                SldsBottomTabItem(
                    label: 'Search',
                    icon: const Icon(Icons.search),
                    onPressed: () {}),
                SldsBottomTabItem(
                    label: 'Saved',
                    icon: const Icon(Icons.bookmark),
                    onPressed: () {}),
                SldsBottomTabItem(
                    label: 'Inbox',
                    icon: const Icon(Icons.mail),
                    badgeLabel: '2',
                    onPressed: () {}),
                SldsBottomTabItem(
                    label: 'More',
                    icon: const Icon(Icons.menu),
                    onPressed: () {}),
              ],
            ),
          ),
        ),
      );

  testWidgets('matches the five-segment Figma contract and activates items',
      (tester) async {
    var taps = 0;
    await tester.pumpWidget(buildWidget(onPressed: () => taps++));
    expect(find.text('Inbox'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    await tester.tap(find.text('Home'));
    expect(taps, 1);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(taps, 2);
  });

  testWidgets('fills a narrow mobile parent without overflow', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    await tester.pumpWidget(buildWidget());
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(SldsBottomTabBar)).width, 320);
    addTearDown(() => tester.binding.setSurfaceSize(null));
  });

  testWidgets('locks source tab typography, icon slot, and reference width',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsBottomTabBar(
              selectedIndex: 0,
              items: [
                SldsBottomTabItem(
                  label: 'Home',
                  icon: const Icon(Icons.home, size: 72),
                  onPressed: () {},
                ),
                SldsBottomTabItem(
                  label: 'Search',
                  icon: const Icon(Icons.search, size: 72),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
    expect(
      tester.getSize(
        find.descendant(
          of: find.byType(SldsBottomTabBar),
          matching: find.byType(Material),
        ),
      ),
      const Size(393, 64),
    );
    final style = tester.widget<Text>(find.text('Home')).style!;
    expect(style.fontSize, 12);
    expect(style.height, 1.5);
    expect(style.letterSpacing, .2);
    expect(
      find.descendant(
        of: find.byType(SldsBottomTabBar),
        matching: find.byType(FittedBox),
      ),
      findsNWidgets(2),
    );
  });
}
