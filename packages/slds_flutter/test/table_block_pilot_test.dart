import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders both Figma table block types in a narrow column',
      (tester) async {
    var presses = 0;
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SizedBox(
            width: 180,
            child: Column(children: [
              SldsTableBlock(
                label: 'Status',
                type: SldsTableBlockType.header,
                onPressed: () => presses++,
              ),
              const SldsTableBlock(
                label: 'In review',
                type: SldsTableBlockType.cell,
              ),
            ]),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('Status'));
    expect(presses, 1);
    expect(find.byIcon(Icons.filter_alt_outlined), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
