import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('uses supplied localized content, illustration, and action',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SizedBox(
            width: 280,
            child: SldsEmptyState(
              illustration: const Icon(Icons.folder_open, size: 120),
              title: 'තවම ලේඛන නැත',
              description: 'එකතු කළ ලේඛන මෙහි පෙන්වනු ඇත.',
              action: SldsButton.label(
                label: 'එක් කරන්න',
                onPressed: () {},
              ),
            ),
          ),
        ),
      ),
    ));
    expect(find.byIcon(Icons.folder_open), findsOneWidget);
    expect(find.text('තවම ලේඛන නැත'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('locks source typography and the 216×180 illustration slot',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SldsEmptyState(
            illustration: const Icon(Icons.folder_open, size: 320),
            title: 'No documents added yet',
            description: 'Your uploaded documents will appear here once added.',
            action: SldsButton.label(
              label: 'Add Document',
              size: SldsButtonSize.large,
              onPressed: () {},
            ),
          ),
        ),
      ),
    ));
    final title =
        tester.widget<Text>(find.text('No documents added yet')).style!;
    final description = tester
        .widget<Text>(
            find.text('Your uploaded documents will appear here once added.'))
        .style!;
    expect(title.fontSize, 18);
    expect(title.height, closeTo(24 / 18, .0001));
    expect(description.fontSize, 11);
    expect(description.height, closeTo(20 / 11, .0001));
    expect(
      find.descendant(
        of: find.byType(SldsEmptyState),
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is SizedBox && widget.width == 216 && widget.height == 180,
        ),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byType(SldsEmptyState),
        matching: find.byType(FittedBox),
      ),
      findsOneWidget,
    );
  });
}
