import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('localizes and wraps in a narrow parent', (tester) async {
    await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
            data: SldsTokenSet.light(),
            child: Scaffold(
                body: SizedBox(
                    width: 320,
                    child: SldsMasthead(
                        identity: const Text('රාජ්‍ය වෙබ් අඩවිය'),
                        languages: [
                          SldsMastheadLanguage(
                              label: 'English', selected: true),
                          const SldsMastheadLanguage(label: 'සිංහල'),
                          const SldsMastheadLanguage(label: 'தமிழ்')
                        ]))))));
    expect(find.text('தமிழ்'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
