import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  Widget buildWidget({
    VoidCallback? onAllFilters,
    VoidCallback? onReset,
  }) =>
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsFilterTopBar(
              items: [
                SldsFilterTopBarItem(
                  label: 'Filter Four',
                  selected: true,
                  count: 3,
                  onPressed: () {},
                ),
                SldsFilterTopBarItem(label: 'Filter One', onPressed: () {}),
              ],
              allFiltersLabel: 'All Filters',
              resetLabel: 'Reset',
              onAllFilters: onAllFilters ?? () {},
              onReset: onReset ?? () {},
            ),
          ),
        ),
      );

  testWidgets('renders Figma actions and invokes all-filter/reset',
      (tester) async {
    var all = 0;
    var reset = 0;
    await tester.pumpWidget(buildWidget(
      onAllFilters: () => all++,
      onReset: () => reset++,
    ));
    expect(find.text('Filter Four'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    await tester.tap(find.text('All Filters'));
    await tester.tap(find.text('Reset'));
    expect(all, 1);
    expect(reset, 1);
  });

  testWidgets('wraps controls on a phone width', (tester) async {
    await tester.binding.setSurfaceSize(const Size(250, 500));
    await tester.pumpWidget(buildWidget());
    expect(tester.takeException(), isNull);
    addTearDown(() => tester.binding.setSurfaceSize(null));
  });
}
