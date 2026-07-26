import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders Figma description-list structure responsively',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SizedBox(
              width: 320,
              child: SldsDescriptionList(
                title: 'User Account Metadata',
                semanticLabel: 'Account metadata',
                items: const [
                  SldsDescriptionListItem(term: 'Full name', detail: 'Jhon Doe'),
                  SldsDescriptionListItem(
                    term: 'Account Status',
                    detail: 'Active',
                  ),
                  SldsDescriptionListItem(
                    term: 'Last login',
                    detail: '2 hours ago',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.text('User Account Metadata'), findsOneWidget);
    expect(find.text('Account Status'), findsOneWidget);
    expect(find.text('2 hours ago'), findsOneWidget);
    expect(
      tester.getSemantics(find.byType(SldsDescriptionList)).label,
      contains('Account metadata'),
    );
    expect(tester.takeException(), isNull);
  });
}
