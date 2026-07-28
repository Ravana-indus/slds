import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _host(Widget child, {double width = 320}) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: SizedBox(width: width, child: child)),
      ),
    );

void main() {
  final sections = [
    SldsFlyoutSection(
      title: 'Services',
      items: [
        SldsFlyoutItem(
          title: 'Apply online',
          description: 'Start an application',
          icon: const Icon(Icons.description_outlined),
        ),
      ],
    ),
  ];

  testWidgets('renders every Figma Flyout type without a phone overflow',
      (tester) async {
    for (final type in SldsFlyoutType.values) {
      await tester.pumpWidget(_host(SldsFlyout(
        type: type,
        sections: sections,
        background: const ColoredBox(color: Colors.transparent),
      )));
      expect(find.text('Apply online'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('exposes the destination label and action', (tester) async {
    var calls = 0;
    await tester.pumpWidget(_host(SldsFlyout(
      type: SldsFlyoutType.single,
      sections: [
        SldsFlyoutSection(items: [
          SldsFlyoutItem(
            title: 'Apply online',
            semanticLabel: 'Apply for a service',
            onPressed: () => calls++,
          ),
        ]),
      ],
    )));
    await tester.tap(find.bySemanticsLabel('Apply for a service'));
    expect(calls, 1);
  });

  testWidgets('uses each live Figma content-card geometry', (tester) async {
    const expected = <SldsFlyoutType, Size>{
      SldsFlyoutType.defaultState: Size(544, 492),
      SldsFlyoutType.double: Size(544, 230),
      SldsFlyoutType.single: Size(256, 230),
      SldsFlyoutType.basic: Size(664, 358),
    };
    for (final entry in expected.entries) {
      await tester.pumpWidget(_host(
        SldsFlyout(
          type: entry.key,
          sections: sections,
          background: const ColoredBox(color: Colors.transparent),
        ),
        width: 800,
      ));
      expect(
        tester.getSize(
          find.descendant(
            of: find.byType(SldsFlyout),
            matching: find.byType(Material),
          ),
        ),
        entry.value,
        reason: entry.key.name,
      );
    }
  });
}
