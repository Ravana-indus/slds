import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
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
