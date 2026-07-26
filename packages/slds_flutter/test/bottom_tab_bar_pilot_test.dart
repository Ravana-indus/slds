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
}
