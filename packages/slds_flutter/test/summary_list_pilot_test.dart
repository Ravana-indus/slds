import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders responsive localized summary rows', (tester) async {
    await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
            data: SldsTokenSet.light(),
            child: Scaffold(
                body: SizedBox(
                    width: 320,
                    child: SldsSummaryList(items: const [
                      SldsSummaryItem(label: 'அடையாளம்', value: 'සේවාව-01'),
                      SldsSummaryItem(
                          label: 'Status', trailing: Text('In Review'))
                    ]))))));
    expect(find.text('සේවාව-01'), findsOneWidget);
    expect(find.text('In Review'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
