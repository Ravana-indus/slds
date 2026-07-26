import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders Figma controls and keeps sheet content responsive',
      (tester) async {
    var backCalls = 0;
    var closeCalls = 0;
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SizedBox(
            width: 320,
            child: SldsBottomSheet(
              title: 'පියවර',
              backSemanticLabel: 'ආපසු',
              closeSemanticLabel: 'වසන්න',
              onBack: () => backCalls++,
              onClose: () => closeCalls++,
              child: const Text('Sheet content'),
            ),
          ),
        ),
      ),
    ));
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.tap(find.byIcon(Icons.close));
    expect(backCalls, 1);
    expect(closeCalls, 1);
    expect(find.text('Sheet content'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
