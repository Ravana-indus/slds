import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _host(Widget child, {double width = 400}) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child:
            Scaffold(body: SizedBox(width: width, height: 800, child: child)),
      ),
    );

List<SldsSidebarNavigationSection> _sections(VoidCallback onTap) => [
      SldsSidebarNavigationSection(
        title: 'සේවා',
        items: [
          SldsSidebarNavigationItem(
            label: 'Dashboard',
            semanticLabel: 'Dashboard navigation',
            icon: const Icon(Icons.dashboard_outlined),
            selected: true,
            onPressed: onTap,
          ),
          const SldsSidebarNavigationItem(
            label: 'கணக்கு',
            semanticLabel: 'Account navigation',
            icon: Icon(Icons.person_outline),
          ),
        ],
      ),
    ];

void main() {
  testWidgets(
      'expanded variant shows title, groups, and caller supplied content',
      (tester) async {
    await tester.pumpWidget(_host(SldsSidebarNavigation(
      type: SldsSidebarNavigationType.expanded,
      logo: const Icon(Icons.local_florist),
      title: 'Ministry Name',
      sections: _sections(() {}),
      account: const Text('Account'),
    )));

    expect(find.text('Ministry Name'), findsOneWidget);
    expect(find.text('සේවා'), findsOneWidget);
    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('கணக்கு'), findsOneWidget);
    expect(find.text('Account'), findsOneWidget);
  });

  testWidgets('collapsed variant remains usable inside a narrow parent',
      (tester) async {
    var tapped = false;
    await tester.pumpWidget(_host(
      SldsSidebarNavigation(
        type: SldsSidebarNavigationType.collapsed,
        logo: const Icon(Icons.local_florist),
        sections: _sections(() => tapped = true),
      ),
      width: 72,
    ));

    expect(find.text('Dashboard'), findsNothing);
    await tester.tap(find.bySemanticsLabel('Dashboard navigation'));
    expect(tapped, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('collapsed tooltip behavior follows Figma Tooltip property',
      (tester) async {
    await tester.pumpWidget(_host(SldsSidebarNavigation(
      type: SldsSidebarNavigationType.collapsed,
      logo: const Icon(Icons.local_florist),
      sections: _sections(() {}),
    )));
    expect(find.byType(Tooltip), findsNWidgets(2));

    await tester.pumpWidget(_host(SldsSidebarNavigation(
      type: SldsSidebarNavigationType.collapsed,
      logo: const Icon(Icons.local_florist),
      sections: _sections(() {}),
      showTooltips: false,
    )));
    expect(find.byType(Tooltip), findsNothing);
  });
}
