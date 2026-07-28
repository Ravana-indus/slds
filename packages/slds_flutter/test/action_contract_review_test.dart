import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _host(Widget child) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: Center(child: child)),
      ),
    );

void main() {
  testWidgets('Button typography matches the Figma size contract',
      (tester) async {
    const expected = <SldsButtonSize, List<double>>{
      SldsButtonSize.small: [14, 24],
      SldsButtonSize.medium: [16, 20],
      SldsButtonSize.large: [18, 24],
      SldsButtonSize.extraLarge: [18, 24],
    };
    for (final entry in expected.entries) {
      await tester.pumpWidget(_host(SldsButton.label(
        label: 'Action',
        size: entry.key,
        onPressed: () {},
      )));
      final style = tester
          .widget<DefaultTextStyle>(
            find.descendant(
              of: find.byType(SldsButton),
              matching: find.byType(DefaultTextStyle),
            ),
          )
          .style;
      expect(style.fontSize, entry.value[0]);
      expect(style.height, closeTo(entry.value[1] / entry.value[0], 0.001));
      expect(
        style.fontWeight,
        entry.key == SldsButtonSize.large ||
                entry.key == SldsButtonSize.extraLarge
            ? FontWeight.w500
            : FontWeight.w400,
      );
    }
  });

  testWidgets('Icon Button scales caller icons into the Figma containers',
      (tester) async {
    const expected = <SldsButtonSize, double>{
      SldsButtonSize.small: 16,
      SldsButtonSize.medium: 20,
      SldsButtonSize.large: 24,
      SldsButtonSize.extraLarge: 24,
    };
    for (final entry in expected.entries) {
      await tester.pumpWidget(_host(SldsIconButton(
        icon: const Icon(Icons.add, size: 72),
        semanticLabel: 'Add',
        size: entry.key,
        onPressed: () {},
      )));
      await tester.pumpAndSettle();
      final outer = tester.getSize(find.byType(AnimatedContainer));
      expect(
          outer,
          Size(
            entry.key == SldsButtonSize.small
                ? 28.0
                : entry.key == SldsButtonSize.medium
                    ? 36.0
                    : entry.key == SldsButtonSize.large
                        ? 48.0
                        : 56.0,
            entry.key == SldsButtonSize.small
                ? 28.0
                : entry.key == SldsButtonSize.medium
                    ? 36.0
                    : entry.key == SldsButtonSize.large
                        ? 48.0
                        : 56.0,
          ));
      expect(
        find.descendant(
          of: find.byType(SldsIconButton),
          matching: find.byType(FittedBox),
        ),
        findsOneWidget,
      );
    }
  });
}
