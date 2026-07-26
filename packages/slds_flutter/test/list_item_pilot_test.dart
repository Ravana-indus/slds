import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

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
}
