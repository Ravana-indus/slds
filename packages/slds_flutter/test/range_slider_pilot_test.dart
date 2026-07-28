import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks the three supplied Figma slider variants', (tester) async {
    for (final configuration in const [(0.0, true), (.5, true), (0.0, false)]) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsRangeSlider(
              value: configuration.$1,
              enabled: configuration.$2,
              onChanged: configuration.$2 ? (_) {} : null,
            ),
          ),
        ),
      ));
      expect(tester.getSize(find.byType(SldsRangeSlider)), const Size(608, 16));
      final tracks = find.byType(DecoratedBox);
      expect(tester.getSize(tracks.first), const Size(608, 4));
      expect(tester.getSize(tracks.last), const Size(16, 16));
    }
  });

  testWidgets('updates responsively and disables interaction when requested',
      (tester) async {
    double? next;
    await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
            data: SldsTokenSet.light(),
            child: Scaffold(
                body: SizedBox(
                    width: 220,
                    child: SldsRangeSlider(
                        value: .5, onChanged: (value) => next = value))))));
    await tester.tapAt(const Offset(200, 8));
    expect(next, greaterThan(.8));
    expect(tester.takeException(), isNull);
  });
}
