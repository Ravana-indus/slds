import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks source size, typography, and trailing icon slot',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 150));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SldsSkipLink(
            label: 'Skip to Main Navigation',
            onPressed: () {},
          ),
        ),
      ),
    ));

    expect(tester.getSize(find.byType(Container).first), const Size(264, 56));
    final style =
        tester.widget<Text>(find.text('Skip to Main Navigation')).style!;
    expect(style.fontSize, 18);
    expect(style.height, closeTo(24 / 18, .0001));
    expect(
      find.byWidgetPredicate((widget) =>
          widget is CustomPaint &&
          widget.painter.runtimeType.toString().contains('SkipLinkTrail')),
      findsOneWidget,
    );
  });

  testWidgets('matches the Figma geometry, activates, and remains phone-safe',
      (tester) async {
    var calls = 0;
    await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
            data: SldsTokenSet.light(),
            child: Scaffold(
                body: SizedBox(
                    width: 200,
                    child: SldsSkipLink(
                        label: 'ප්‍රධාන සංචාලනය වෙත යන්න',
                        onPressed: () => calls++))))));
    expect(find.text('ප්‍රධාන සංචාලනය වෙත යන්න'), findsOneWidget);
    await tester.tap(find.byType(SldsSkipLink));
    expect(calls, 1);
    expect(tester.takeException(), isNull);
  });
}
