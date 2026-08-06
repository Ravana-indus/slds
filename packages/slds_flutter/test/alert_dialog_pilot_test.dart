import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks source geometry, typography, and Figma action slots',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(500, 220));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SldsAlertDialog(
            title: 'Alert Title',
            message:
                'Here is a sample alert dialog showcasing interactive buttons for user actions.',
            declineAction: SldsButton.label(
              label: 'Decline',
              variant: SldsButtonVariant.secondary,
              onPressed: () {},
            ),
            confirmAction: SldsButton.label(label: 'Confrim', onPressed: () {}),
          ),
        ),
      ),
    ));

    // 300x152 is the Figma reference, now expressed as constraints so the
    // dialog clamps to a narrow phone and grows with the user's text size.
    final dialog = find.byWidgetPredicate(
      (widget) =>
          widget is ConstrainedBox && widget.constraints.minWidth == 300,
    );
    final dialogSize = tester.getSize(dialog.first);
    expect(dialogSize.width, 300);
    expect(dialogSize.height, greaterThanOrEqualTo(152));
    final titleStyle = tester.widget<Text>(find.text('Alert Title')).style!;
    expect(titleStyle.fontSize, 18);
    expect(titleStyle.height, closeTo(28 / 18, .0001));
    final messageStyle = tester
        .widget<Text>(find.text(
          'Here is a sample alert dialog showcasing interactive buttons for user actions.',
        ))
        .style!;
    expect(messageStyle.fontSize, 14);
    expect(messageStyle.height, closeTo(22 / 14, .0001));
    expect(find.text('Decline'), findsOneWidget);
    expect(find.text('Confrim'), findsOneWidget);
  });

  testWidgets('uses caller-owned localized alert actions', (tester) async {
    await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
            data: SldsTokenSet.light(),
            child: Scaffold(
                body: SldsAlertDialog(
                    title: 'තහවුරු කරන්න',
                    message: 'செயலை உறுதிப்படுத்து',
                    cancelAction: const Text('අවලංගු'),
                    declineAction: const Text('மறுக்கவும்'),
                    confirmAction: const Text('තහවුරු'))))));
    expect(find.text('තහවුරු'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
