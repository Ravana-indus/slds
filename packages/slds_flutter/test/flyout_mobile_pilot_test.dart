import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders all Figma mobile Flyout types within a phone width',
      (tester) async {
    for (final type in SldsFlyoutMobileType.values) {
      await tester.pumpWidget(MaterialApp(
          home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
            body: SizedBox(
                width: 320,
                child: SldsFlyoutMobile(
                  type: type,
                  rows: [
                    SldsFlyoutItem(
                        title: 'Services',
                        icon: const Icon(Icons.keyboard_arrow_down))
                  ],
                  sections: [
                    SldsFlyoutSection(
                        title: 'Services',
                        items: [SldsFlyoutItem(title: 'Apply online')])
                  ],
                ))),
      )));
      expect(find.text('Services'), findsWidgets);
      expect(tester.takeException(), isNull);
    }
  });
}
