import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks all source variant heights, typography, and icon slots',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(900, 400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: Column(
            children: [
              for (final variant in SldsBannerVariant.values)
                SldsBanner(message: variant.name, variant: variant),
            ],
          ),
        ),
      ),
    ));

    final banners = find.byWidgetPredicate(
      (widget) =>
          widget is SizedBox && widget.width == 800 && widget.height == 52,
    );
    expect(banners, findsNWidgets(5));
    final style = tester.widget<Text>(find.text('warning')).style!;
    expect(style.fontSize, 14);
    expect(style.height, closeTo(22 / 14, .0001));
    expect(find.byIcon(Icons.warning_amber_outlined), findsNWidgets(2));
    expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
  });

  testWidgets('renders all five Figma Banner variants within a phone parent',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
            data: SldsTokenSet.light(),
            child: Scaffold(
                body: SizedBox(
                    width: 320,
                    child: Column(children: [
                      for (final variant in SldsBannerVariant.values)
                        SldsBanner(
                            message: 'සිංහල සහ தமிழ் banner message',
                            variant: variant)
                    ]))))));
    expect(find.byType(SldsBanner), findsNWidgets(5));
    expect(tester.takeException(), isNull);
  });
}
