import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  const options = [
    SldsFilterDropdownOption(value: 'one', label: 'Option One'),
    SldsFilterDropdownOption(value: 'two', label: 'Option Two'),
    SldsFilterDropdownOption(value: 'three', label: 'Option Three'),
    SldsFilterDropdownOption(value: 'four', label: 'Option Four'),
    SldsFilterDropdownOption(value: 'five', label: 'Option Five'),
  ];

  Widget buildWidget({
    SldsFilterDropdownSelection selection =
        SldsFilterDropdownSelection.multiple,
    ValueChanged<Set<String>>? onSelectionChanged,
  }) =>
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsFilterDropdown<String>(
              options: options,
              selectedValues: const {'one'},
              selection: selection,
              onSelectionChanged: onSelectionChanged ?? (_) {},
              cancelLabel: 'Cancel',
              applyLabel: 'Apply',
              closeSemanticLabel: 'Close filters',
            ),
          ),
        ),
      );

  testWidgets('renders Figma filter controls and invokes footer actions',
      (tester) async {
    await tester.pumpWidget(buildWidget());
    expect(find.text('Option One'), findsOneWidget);
    expect(find.text('Option Five'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
    expect(find.text('Apply'), findsOneWidget);
    expect(find.byTooltip('Close filters'), findsOneWidget);
  });

  testWidgets('returns complete next selections for checkbox and radio modes',
      (tester) async {
    Set<String>? next;
    await tester
        .pumpWidget(buildWidget(onSelectionChanged: (value) => next = value));
    await tester.tap(find.text('Option Two'));
    expect(next, {'one', 'two'});

    await tester.pumpWidget(buildWidget(
      selection: SldsFilterDropdownSelection.single,
      onSelectionChanged: (value) => next = value,
    ));
    await tester.tap(find.text('Option Two'));
    expect(next, {'two'});
  });

  testWidgets('stays within a mobile parent', (tester) async {
    await tester.binding.setSurfaceSize(const Size(220, 700));
    await tester.pumpWidget(buildWidget());
    expect(tester.takeException(), isNull);
    addTearDown(() => tester.binding.setSurfaceSize(null));
  });
}
