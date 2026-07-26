import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  Widget buildWidget({VoidCallback? onClear}) => MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsFilterSideBar(
              title: 'Filters',
              sections: [
                SldsFilterSideBarSection(
                  label: 'Availability',
                  clearLabel: 'Clear',
                  onClear: onClear,
                  child: const SizedBox(height: 100, child: Text('Calendar')),
                ),
                const SldsFilterSideBarSection(
                  label: 'District',
                  child: SizedBox(height: 48, child: Text('District selector')),
                ),
              ],
            ),
          ),
        ),
      );

  testWidgets('renders application-controlled sections and clear action',
      (tester) async {
    var clears = 0;
    await tester.pumpWidget(buildWidget(onClear: () => clears++));
    expect(find.text('Filters'), findsOneWidget);
    expect(find.text('Availability'), findsOneWidget);
    expect(find.text('District selector'), findsOneWidget);
    await tester.tap(find.text('Clear'));
    expect(clears, 1);
  });

  testWidgets('has no narrow-phone overflow', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 700));
    await tester.pumpWidget(buildWidget());
    expect(tester.takeException(), isNull);
    addTearDown(() => tester.binding.setSurfaceSize(null));
  });
}
