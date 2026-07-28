import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _host(Widget child, {double? width}) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: SizedBox(width: width, child: child)),
      ),
    );

void main() {
  testWidgets('matches both Figma layouts with caller-owned icon slots',
      (tester) async {
    var menuCalls = 0;
    await tester.pumpWidget(_host(SldsMainNavigation(
      type: SldsMainNavigationType.desktop,
      logo: const Icon(Icons.account_balance),
      title: 'Ministry Name',
      items: [
        SldsMainNavigationItem(
          label: 'Services',
          trailing: const Icon(Icons.keyboard_arrow_down),
          onPressed: () {},
        ),
      ],
    )));
    expect(find.text('Ministry Name'), findsOneWidget);
    expect(find.byIcon(Icons.keyboard_arrow_down), findsOneWidget);

    await tester.pumpWidget(_host(
      SldsMainNavigation(
        type: SldsMainNavigationType.mobile,
        logo: const Icon(Icons.account_balance),
        title: 'අමාත්‍යාංශ නාමය',
        menuIcon: const Icon(Icons.menu),
        menuSemanticLabel: 'Open navigation',
        onMenuPressed: () => menuCalls++,
      ),
      width: 320,
    ));
    expect(find.text('අමාත්‍යාංශ නාමය'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Open navigation'));
    expect(menuCalls, 1);
  });

  testWidgets('keeps mobile layout inside a narrow parent', (tester) async {
    await tester.pumpWidget(_host(
      SldsMainNavigation(
        type: SldsMainNavigationType.mobile,
        logo: const Icon(Icons.account_balance),
        title: 'ශ්‍රී ලංකා රජයේ අමාත්‍යාංශය',
        menuIcon: const Icon(Icons.menu),
      ),
      width: 320,
    ));
    expect(tester.takeException(), isNull);
  });
}
