import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders Figma states and invokes filter action', (tester) async {
    var calls = 0;
    await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
            data: SldsTokenSet.light(),
            child: Scaffold(
                body: SldsFilterButton(
                    label: 'දිනය',
                    selected: true,
                    count: 3,
                    onPressed: () => calls++)))));
    await tester.tap(find.byType(SldsFilterButton));
    expect(calls, 1);
    expect(find.text('3'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
