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

    // The 68px source height is now a minimum carried by a ConstrainedBox so
    // the snackbar can grow at large text sizes, so match on the width box and
    // assert the height as a floor.
    final snackbar = find.byWidgetPredicate(
      (widget) => widget is SizedBox && widget.width == 361,
    );
    final snackbarSize = tester.getSize(snackbar.first);
    expect(snackbarSize.width, 361);
    expect(snackbarSize.height, greaterThanOrEqualTo(68));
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
