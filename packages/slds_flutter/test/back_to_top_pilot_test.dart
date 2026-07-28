import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _host(Widget child) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: Center(child: child)),
      ),
    );

void main() {
  testWidgets('matches the Figma geometry, semantics, and activation contract',
      (tester) async {
    var calls = 0;
    await tester.pumpWidget(_host(SldsBackToTop(
      semanticLabel: 'Back to top',
      onPressed: () => calls++,
    )));

    expect(find.bySemanticsLabel('Back to top'), findsOneWidget);
    expect(tester.getSize(find.byType(AnimatedContainer)), const Size(60, 60));
    expect(tester.getSize(find.byIcon(Icons.keyboard_arrow_up)),
        const Size(20, 20));
    await tester.tap(find.bySemanticsLabel('Back to top'));
    expect(calls, 1);
  });

  testWidgets('supports each Figma visual state and disabled behavior',
      (tester) async {
    for (final state in SldsBackToTopState.values) {
      await tester.pumpWidget(_host(SldsBackToTop(
        semanticLabel: state.name,
        onPressed: () {},
        state: state,
      )));
      expect(find.bySemanticsLabel(state.name), findsOneWidget);
    }
    await tester.pumpWidget(_host(const SldsBackToTop(
      semanticLabel: 'Disabled back to top',
      onPressed: null,
    )));
    expect(
      tester
          .getSemantics(find.byType(SldsBackToTop))
          .hasFlag(SemanticsFlag.isEnabled),
      isFalse,
    );
  });
}
