import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders every Figma Slot state', (tester) async {
    for (final state in SldsSlotState.values) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(body: SldsSlot(state: state, child: const Text('1'))),
        ),
      ));
      expect(find.text('1'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
