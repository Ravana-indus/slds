import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks source geometry and loading label typography',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(500, 150));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: const Scaffold(body: SldsLoadingSpinner(label: 'Loading...')),
      ),
    ));

    final spinner = find.byWidgetPredicate(
      (widget) =>
          widget is ConstrainedBox &&
          widget.constraints.minWidth == 393,
    );
    // 393 is the Figma mobile width, now clamped to the parent; 98 is a
    // minimum that scales with the user's text size.
    final spinnerSize = tester.getSize(spinner.first);
    expect(spinnerSize.width, 393);
    expect(spinnerSize.height, greaterThanOrEqualTo(98));
    final mark = find.byWidgetPredicate(
      (widget) =>
          widget is SizedBox && widget.width == 72 && widget.height == 72,
    );
    expect(tester.getSize(mark), const Size(72, 72));
    final style = tester.widget<Text>(find.text('Loading...')).style!;
    expect(style.fontSize, 16);
    expect(style.height, closeTo(20 / 16, .0001));
  });

  testWidgets('renders localized indeterminate and determinate loading states',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: const Scaffold(
          body: SizedBox(
            width: 280,
            child: SldsLoadingSpinner(label: 'පූරණය වෙමින් පවතී…', value: .5),
          ),
        ),
      ),
    ));
    expect(find.byType(CustomPaint), findsNWidgets(2));
    expect(find.text('පූරණය වෙමින් පවතී…'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
