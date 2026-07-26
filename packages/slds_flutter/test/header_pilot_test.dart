import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders both Figma Header states and handles keyboard actions',
      (tester) async {
    var leadingPressed = false;
    var trailingPressed = false;
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: Column(
              children: [
                SldsHeader(
                  pageTitle: 'Page title',
                  onLeadingPressed: () => leadingPressed = true,
                  onTrailingPressed: () => trailingPressed = true,
                ),
                SldsHeader(
                  pageTitle: 'Page title',
                  state: SldsHeaderState.progress,
                  onTrailingPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
    expect(find.byType(SldsHeader), findsNWidgets(2));
    expect(find.text('Page title'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(leadingPressed, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    expect(trailingPressed, isTrue);
  });
}
