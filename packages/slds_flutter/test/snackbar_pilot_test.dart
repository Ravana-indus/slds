import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks source geometry, typography, and action sizing',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(500, 150));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SldsSnackbar(
            title: 'Title Text',
            description: 'Enter the description text',
            actionLabel: 'Button',
            onAction: () {},
          ),
        ),
      ),
    ));

    final snackbar = find.byWidgetPredicate(
      (widget) =>
          widget is SizedBox && widget.width == 361 && widget.height == 68,
    );
    expect(tester.getSize(snackbar), const Size(361, 68));
    final titleStyle = tester.widget<Text>(find.text('Title Text')).style!;
    expect(titleStyle.fontSize, 14);
    expect(titleStyle.height, closeTo(22 / 14, .0001));
    final descriptionStyle =
        tester.widget<Text>(find.text('Enter the description text')).style!;
    expect(descriptionStyle.fontSize, 12);
    expect(descriptionStyle.height, closeTo(18 / 12, .0001));
    expect(descriptionStyle.letterSpacing, .2);
    expect(find.byType(SldsButton), findsOneWidget);
  });
}
