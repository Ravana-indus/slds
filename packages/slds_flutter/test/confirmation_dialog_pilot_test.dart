import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks source geometry, typography, and action slots',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 300));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SldsConfirmationDialog(
            title: 'Do you want to delete your information',
            description:
                'Do you really want to delete your information permanently. This process cannot be undone.',
            cancelAction: SldsButton.label(
              label: 'Cancel',
              variant: SldsButtonVariant.secondary,
              onPressed: () {},
            ),
            confirmAction: SldsButton.label(
              label: 'Yes, Delete',
              onPressed: () {},
            ),
          ),
        ),
      ),
    ));

    final dialog = find.byWidgetPredicate(
      (widget) =>
          widget is ConstrainedBox && widget.constraints.maxWidth == 462,
    );
    expect(tester.getSize(dialog), const Size(462, 192));
    final titleStyle = tester
        .widget<Text>(
          find.text('Do you want to delete your information'),
        )
        .style!;
    expect(titleStyle.fontSize, 18);
    expect(titleStyle.height, closeTo(28 / 18, .0001));
    final descriptionStyle = tester
        .widget<Text>(
          find.text(
            'Do you really want to delete your information permanently. This process cannot be undone.',
          ),
        )
        .style!;
    expect(descriptionStyle.fontSize, 14);
    expect(descriptionStyle.height, closeTo(22 / 14, .0001));
    expect(find.text('Cancel'), findsOneWidget);
    expect(find.text('Yes, Delete'), findsOneWidget);
  });

  testWidgets('renders localized confirmation content and both caller actions',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SizedBox(
            width: 320,
            child: SldsConfirmationDialog(
              title: 'ඔබට මකා දැමීමට අවශ්‍යද?',
              description: 'මෙම ක්‍රියාව ආපසු හැරවිය නොහැක.',
              cancelAction:
                  SldsButton.label(label: 'අවලංගු කරන්න', onPressed: () {}),
              confirmAction:
                  SldsButton.label(label: 'තහවුරු කරන්න', onPressed: () {}),
            ),
          ),
        ),
      ),
    ));
    expect(find.text('ඔබට මකා දැමීමට අවශ්‍යද?'), findsOneWidget);
    expect(find.text('තහවුරු කරන්න'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
