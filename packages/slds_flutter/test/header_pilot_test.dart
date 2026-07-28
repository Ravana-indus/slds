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

  testWidgets('matches Header source heights and progress segment geometry',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: Column(
              children: [
                SldsHeader(pageTitle: 'Page title'),
                SldsHeader(
                  pageTitle: 'Page title',
                  state: SldsHeaderState.progress,
                ),
              ],
            ),
          ),
        ),
      ),
    );
    final headers = find.byType(SldsHeader);
    expect(
      tester.getSize(
        find.descendant(
          of: headers.at(0),
          matching: find.byType(DecoratedBox),
        ),
      ),
      const Size(393, 72),
    );
    expect(
      tester.getSize(
        find
            .descendant(
              of: headers.at(1),
              matching: find.byType(DecoratedBox),
            )
            .first,
      ),
      const Size(393, 64),
    );
    final progressSegments = find.descendant(
      of: headers.at(1),
      matching: find.byType(Container),
    );
    expect(progressSegments, findsNWidgets(6));
    for (var index = 0; index < 6; index++) {
      expect(tester.getSize(progressSegments.at(index)), const Size(33.5, 6));
    }
  });

  testWidgets('Progress Bar visibility follows the Figma boolean property',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: const Scaffold(
            body: SldsHeader(
              pageTitle: 'Page title',
              state: SldsHeaderState.progress,
              showProgressBar: false,
            ),
          ),
        ),
      ),
    );
    expect(
      find.descendant(
        of: find.byType(SldsHeader),
        matching: find.byType(Container),
      ),
      findsNothing,
    );
  });
}
