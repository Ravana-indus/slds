import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _host(Widget child) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: Center(child: child)),
      ),
    );

void main() {
  testWidgets('renders all Figma states within a phone constraint',
      (tester) async {
    for (final state in SldsComboBoxState.values) {
      await tester.pumpWidget(_host(SizedBox(
        width: 320,
        child: SldsComboBox(
          label: 'District',
          placeholder: 'Select district',
          options: const ['Colombo', 'Jaffna', 'Kegalle'],
          selectedValues: const ['Colombo', 'Jaffna'],
          onSelectionChanged: (_) {},
          multiple: true,
          visualState: state,
        ),
      )));
      expect(tester.getSize(find.byType(SldsComboBox)).width,
          lessThanOrEqualTo(320));
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('filters, selects, and removes controlled multi-values',
      (tester) async {
    var selected = <String>['Colombo'];
    await tester.pumpWidget(_host(StatefulBuilder(builder: (context, setState) {
      return SldsComboBox(
        label: 'District',
        placeholder: 'Select district',
        options: const ['Colombo', 'Jaffna', 'Kegalle'],
        selectedValues: selected,
        multiple: true,
        clearSelectionSemanticLabel: 'Remove district',
        onSelectionChanged: (value) => setState(() => selected = value),
      );
    })));
    await tester.tap(find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'Jaf');
    await tester.pump();
    expect(find.text('Jaffna'), findsOneWidget);
    await tester.tap(find.text('Jaffna'));
    await tester.pump();
    expect(selected, contains('Jaffna'));
    await tester.tap(find.bySemanticsLabel('Remove district Colombo'));
    await tester.pump();
    expect(selected, isNot(contains('Colombo')));
  });
}
