import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  Widget app(Widget child) => MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(body: child),
        ),
      );

  testWidgets('tab strip uses its Figma reference only when space permits',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 640));
    await tester.pumpWidget(app(SldsTabBar(
      selectedIndex: 0,
      onChanged: (_) {},
      items: const [
        SldsTabItem(label: 'Overview'),
        SldsTabItem(label: 'History'),
        SldsTabItem(label: 'Files'),
        SldsTabItem(label: 'Payments'),
      ],
    )));
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(SldsTabBar)).width, 360);
    addTearDown(() => tester.binding.setSurfaceSize(null));
  });

  testWidgets('navigation drawer stays within a phone parent', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 640));
    await tester.pumpWidget(app(SldsNavigationDrawer(
      title: 'Navigation',
      items: [
        SldsNavigationDrawerItem(label: 'Home', onTap: () {}),
        SldsNavigationDrawerItem(
            label: 'Services', selected: true, onTap: () {}),
        SldsNavigationDrawerItem(label: 'Profile', onTap: () {}),
      ],
    )));
    expect(tester.takeException(), isNull);
    expect(
      tester.getSize(find.byType(SldsNavigationDrawer)).width,
      lessThanOrEqualTo(360),
    );
    addTearDown(() => tester.binding.setSurfaceSize(null));
  });
}
