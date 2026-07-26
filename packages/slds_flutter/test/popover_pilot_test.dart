import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders every Figma popover treatment in a narrow layout',
      (tester) async {
    for (final variant in SldsPopoverVariant.values) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SizedBox(
              width: 240,
              child: SldsPopover(
                title: 'වැදගත් පණිවිඩයක්',
                description: 'අමතර විස්තර මෙහි පෙන්වනු ඇත.',
                variant: variant,
                secondaryAction: SldsButton.label(
                  label: 'හරි',
                  variant: SldsButtonVariant.secondary,
                  onPressed: () {},
                ),
                primaryAction:
                    SldsButton.label(label: 'තව දැනගන්න', onPressed: () {}),
              ),
            ),
          ),
        ),
      ));
      expect(find.text('වැදගත් පණිවිඩයක්'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
