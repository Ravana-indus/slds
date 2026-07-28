import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks source geometry, title typography, and icon slots',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(500, 600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SldsBottomSheet(
            title: 'Onboarding Steps',
            onBack: () {},
            onClose: () {},
            child: const Text('Source slot'),
          ),
        ),
      ),
    ));

    final sheet = find.byWidgetPredicate(
      (widget) =>
          widget is ConstrainedBox && widget.constraints.maxWidth == 361,
    );
    expect(tester.getSize(sheet), const Size(361, 480));
    final titleStyle =
        tester.widget<Text>(find.text('Onboarding Steps')).style!;
    expect(titleStyle.fontSize, 18);
    expect(titleStyle.height, closeTo(24 / 18, .0001));
    expect(tester.getSize(find.byIcon(Icons.arrow_back)), const Size(20, 20));
    expect(tester.getSize(find.byIcon(Icons.close)), const Size(20, 20));
    expect(
      find.byWidgetPredicate(
        (widget) => widget is SizedBox && widget.height == 380,
      ),
      findsOneWidget,
    );
  });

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
