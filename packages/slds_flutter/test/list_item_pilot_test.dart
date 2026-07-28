import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _app(Widget child) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: Center(child: child)),
      ),
    );

void main() {
  testWidgets('renders every Figma List Item state within a phone constraint',
      (tester) async {
    for (final state in SldsListItemVisualState.values) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SizedBox(
              width: 320,
              child: SldsListItem(
                title: 'සේවාව Service',
                description: 'විස්තර Description',
                leading: const Icon(Icons.business_center_outlined),
                visualState: state,
                onTap: () {},
              ),
            ),
          ),
        ),
      ));
      expect(find.text('සේවාව Service'), findsOneWidget);
      expect(find.text('විස්තර Description'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('exposes the Figma slot and badge contract', (tester) async {
    await tester.pumpWidget(_app(const SldsListItem(
      title: 'List Name',
      description: 'Enter the description text',
      leading: Icon(Icons.business_center_outlined),
      badge: SldsBadge(label: 'New', type: SldsBadgeType.success),
      trailing: Icon(Icons.chevron_right),
      onTap: _noop,
    )));
    expect(find.text('New'), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    expect(tester.getSize(find.byType(SldsListItem)).height,
        greaterThanOrEqualTo(58));
  });
}

void _noop() {}
