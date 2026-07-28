import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders every Figma Service Card state responsively',
      (tester) async {
    for (final state in SldsServiceCardVisualState.values) {
      await tester.pumpWidget(MaterialApp(
          home: SldsTheme(
              data: SldsTokenSet.light(),
              child: Scaffold(
                  body: SizedBox(
                      width: 320,
                      child: SldsServiceCard(
                          title: 'සේවාව Service',
                          description: 'විස්තර',
                          visualState: state))))));
      expect(find.text('සේවාව Service'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('renders the Figma leading slot, badge, and trailing affordance',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: const Scaffold(
          body: SldsServiceCard(
            title: 'Service Name',
            slot: Icon(Icons.description_outlined),
            badge: SldsBadge(label: 'Success', type: SldsBadgeType.success),
            trailing: Icon(Icons.chevron_right),
          ),
        ),
      ),
    ));
    expect(find.text('Success'), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
  });
}
