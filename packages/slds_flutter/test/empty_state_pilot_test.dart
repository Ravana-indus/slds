import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('uses supplied localized content, illustration, and action',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SizedBox(
            width: 280,
            child: SldsEmptyState(
              illustration: const Icon(Icons.folder_open, size: 120),
              title: 'තවම ලේඛන නැත',
              description: 'එකතු කළ ලේඛන මෙහි පෙන්වනු ඇත.',
              action: SldsButton.label(
                label: 'එක් කරන්න',
                onPressed: () {},
              ),
            ),
          ),
        ),
      ),
    ));
    expect(find.byIcon(Icons.folder_open), findsOneWidget);
    expect(find.text('තවම ලේඛන නැත'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
