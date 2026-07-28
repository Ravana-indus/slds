import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders every Figma error-state type responsively',
      (tester) async {
    for (final type in SldsErrorStateType.values) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SizedBox(
              width: 320,
              child: SldsErrorState(
                type: type,
                illustration: const Icon(Icons.error_outline, size: 120),
                title: 'සේවාව ලබා ගත නොහැක',
                description: 'කරුණාකර පසුව නැවත උත්සාහ කරන්න.',
                action: SldsButton.label(label: 'මුල් පිටුව', onPressed: () {}),
              ),
            ),
          ),
        ),
      ));
      expect(find.text('සේවාව ලබා ගත නොහැක'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('locks source typography and the 216×180 illustration slot',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SldsErrorState(
            type: SldsErrorStateType.pageNotFound,
            illustration: const Icon(Icons.find_in_page_outlined, size: 320),
            title: 'Page not found',
            description: 'Sorry we were unable to find that page',
            action: SldsButton.label(
              label: 'Go to Home',
              variant: SldsButtonVariant.secondary,
              size: SldsButtonSize.large,
              onPressed: () {},
            ),
          ),
        ),
      ),
    ));
    final title = tester.widget<Text>(find.text('Page not found')).style!;
    final description = tester
        .widget<Text>(find.text('Sorry we were unable to find that page'))
        .style!;
    expect(title.fontSize, 18);
    expect(title.height, closeTo(24 / 18, .0001));
    expect(description.fontSize, 11);
    expect(description.height, closeTo(20 / 11, .0001));
    expect(
      find.descendant(
        of: find.byType(SldsErrorState),
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is SizedBox && widget.width == 216 && widget.height == 180,
        ),
      ),
      findsOneWidget,
    );
  });
}
