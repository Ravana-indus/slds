import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks Figma frame, source copy style, and WarningCircle slot',
      (tester) async {
    const message = 'Source warning copy';
    await tester.binding.setSurfaceSize(const Size(900, 120));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: const Scaffold(body: SldsWarningText(message: message)),
      ),
    ));
    final frame = find.descendant(
      of: find.byType(SldsWarningText),
      matching: find.byType(ConstrainedBox),
    );
    expect(tester.getSize(frame), const Size(760, 44));
    final style = tester.widget<Text>(find.text(message)).style!;
    expect(style.fontSize, 18);
    expect(style.height, closeTo(28 / 18, .0001));
    expect(
        tester.getSize(find.byType(SldsWarningCircleIcon)), const Size(28, 28));
  });

  testWidgets('keeps the Figma warning icon and copy accessible on mobile',
      (tester) async {
    const message = 'ඔබගේ වෙනස්කම් වහාම ලියාපදිංචි කරන්න.';
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: const Scaffold(
            body:
                SizedBox(width: 260, child: SldsWarningText(message: message)),
          ),
        ),
      ),
    );

    expect(find.byType(SldsWarningCircleIcon), findsOneWidget);
    expect(find.text(message), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
