import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('matches ten Figma levels within a narrow parent constraint',
      (tester) async {
    for (var value = 0; value <= 100; value += 10) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SizedBox(
              width: 220,
              child: SldsProgressBar(value: value),
            ),
          ),
        ),
      ));
      expect(find.text('$value%'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('locks the source label and segment reference geometry',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: const Scaffold(body: SldsProgressBar(value: 50)),
        ),
      ),
    );
    expect(
      tester.getSize(
        find
            .descendant(
              of: find.byType(SldsProgressBar),
              matching: find.byType(Container),
            )
            .first,
      ),
      const Size(339, 20),
    );
    final style = tester.widget<Text>(find.text('50%')).style!;
    expect(style.fontSize, 16);
    expect(style.height, 1.25);
    final segments = find.byType(AnimatedContainer);
    expect(segments, findsNWidgets(10));
    for (var index = 0; index < 10; index++) {
      expect(tester.getSize(segments.at(index)), const Size(28.7, 6));
    }
  });
}
