import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks the Figma line and center-button contracts',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SizedBox(
            width: 373,
            child: Column(
              children: [
                const SldsDivider(),
                SldsDivider(
                  variant: SldsDividerVariant.withButton,
                  label: 'Button',
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    ));
    expect(tester.getSize(find.byType(Divider).first), const Size(373, 1));
    final action = find.byWidgetPredicate(
      (widget) => widget is SizedBox && widget.height == 28,
    );
    expect(tester.getSize(action).height, 28);
    final style = tester.widget<Text>(find.text('Button')).style!;
    expect(style.fontSize, 14);
    expect(style.height, closeTo(24 / 14, .0001));
    expect(tester.getSize(find.byType(FittedBox)), const Size(16, 16));
  });

  testWidgets('renders both Figma Divider variants responsively',
      (tester) async {
    var pressed = false;
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SizedBox(
            width: 320,
            child: Column(children: [
              const SldsDivider(),
              SldsDivider(
                  variant: SldsDividerVariant.withButton,
                  label: 'More',
                  onPressed: () => pressed = true),
            ]),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('More'));
    expect(pressed, isTrue);
    expect(tester.takeException(), isNull);
  });
}
