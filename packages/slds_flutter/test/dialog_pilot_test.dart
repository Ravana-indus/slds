import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks source geometry, typography, and nested action slots',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(500, 250));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SldsDialog(
            title: 'Basic dialog title',
            message:
                'A dialog is a modal window that appears in front of app content to provide critical information or ask for a decision',
            secondaryAction: SldsButton.label(
              label: 'Cancel',
              variant: SldsButtonVariant.secondary,
              onPressed: () {},
            ),
            primaryAction:
                SldsButton.label(label: 'Continue', onPressed: () {}),
          ),
        ),
      ),
    ));

    final dialog = find.byWidgetPredicate(
      (widget) =>
          widget is SizedBox && widget.width == 300 && widget.height == 178,
    );
    expect(tester.getSize(dialog), const Size(300, 178));
    final titleStyle =
        tester.widget<Text>(find.text('Basic dialog title')).style!;
    expect(titleStyle.fontSize, 18);
    expect(titleStyle.height, closeTo(28 / 18, .0001));
    final descriptionStyle = tester
        .widget<Text>(find.text(
          'A dialog is a modal window that appears in front of app content to provide critical information or ask for a decision',
        ))
        .style!;
    expect(descriptionStyle.fontSize, 14);
    expect(descriptionStyle.height, closeTo(22 / 14, .0001));
    expect(find.text('Cancel'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('requires caller-supplied dialog action content and localizes it',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsDialog(
              title: 'Confirm request',
              message: 'තොරතුරු සුරකින්නද?',
              secondaryAction: SldsButton(
                label: 'නවත්වන්න',
                variant: SldsButtonVariant.secondary,
                size: SldsButtonSize.medium,
                onPressed: () {},
              ),
              primaryAction: SldsButton(
                label: 'தொடரவும்',
                size: SldsButtonSize.medium,
                onPressed: () {},
              ),
            ),
          ),
        ),
      ),
    );
    expect(find.text('තොරතුරු සුරකින්නද?'), findsOneWidget);
    expect(find.text('නවත්වන්න'), findsOneWidget);
    expect(find.text('தொடரவும்'), findsOneWidget);
    expect(find.text('Continue'), findsNothing);
  });
}
