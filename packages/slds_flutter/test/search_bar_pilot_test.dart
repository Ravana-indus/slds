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
  testWidgets('renders Figma states without a fixed mobile overflow',
      (tester) async {
    for (final state in SldsSearchBarState.values) {
      await tester.pumpWidget(_host(SizedBox(
        width: 320,
        child: SldsSearchBar(
          placeholder: 'Search',
          suggestions: const ['First result', 'Second result'],
          visualState: state,
          clearSemanticLabel: 'Clear search',
        ),
      )));
      expect(tester.getSize(find.byType(SldsSearchBar)).width,
          lessThanOrEqualTo(320));
      expect(tester.getSize(find.byType(AnimatedContainer)).height, 52);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('reports query, shows suggestions, selects, and clears',
      (tester) async {
    String? query;
    String? selection;
    await tester.pumpWidget(_host(SldsSearchBar(
      placeholder: 'Search',
      clearSemanticLabel: 'Clear search',
      suggestions: const ['Sri Lanka', 'Service details'],
      onChanged: (value) => query = value,
      onSuggestionSelected: (value) => selection = value,
    )));
    await tester.enterText(find.byType(TextField), 'Sri');
    await tester.pump();
    expect(query, 'Sri');
    expect(find.text('Sri Lanka'), findsOneWidget);
    await tester.tap(find.text('Sri Lanka'));
    expect(selection, 'Sri Lanka');
    await tester.tap(find.bySemanticsLabel('Clear search'));
    await tester.pump();
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text,
        isEmpty);
  });
}
