import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('keeps the Figma warning icon and copy accessible on mobile',
      (tester) async {
    const message = 'ඔබගේ වෙනස්කම් වහාම ලියාපදිංචි කරන්න.';
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: const Scaffold(
            body: SizedBox(width: 260, child: SldsWarningText(message: message)),
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.error), findsOneWidget);
    expect(find.text(message), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
