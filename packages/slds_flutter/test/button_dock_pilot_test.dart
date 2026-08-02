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
  testWidgets('matches the Figma dock geometry and button order',
      (tester) async {
    await tester.pumpWidget(_host(SldsButtonDock(
      primary: SldsButtonDockAction(label: 'Save changes', onPressed: () {}),
      secondary: SldsButtonDockAction(label: 'Save as draft', onPressed: () {}),
      ghost: SldsButtonDockAction(label: 'Discard', onPressed: () {}),
    )));

    // Figma: 393 wide, 16px padding on every edge, three extra-large buttons.
    expect(tester.getSize(find.byType(SldsButtonDock)).width, 393);
    final buttons = find.byType(SldsButton);
    expect(buttons, findsNWidgets(3));

    final dockRect = tester.getRect(find.byType(SldsButtonDock));
    final first = tester.getRect(buttons.at(0));
    final second = tester.getRect(buttons.at(1));
    final third = tester.getRect(buttons.at(2));

    expect(first.left - dockRect.left, 16);
    expect(dockRect.right - first.right, 16);
    expect(first.top - dockRect.top, 16);
    expect(dockRect.bottom - third.bottom, 16);

    // Figma stacks the buttons with a 12px gap, at the extra-large height.
    expect(first.height, 56);
    expect(second.top - first.bottom, 12);
    expect(third.top - second.bottom, 12);

    // Figma fixes the order as Primary, Secondary, then Ghost.
    expect(find.text('Save changes'), findsOneWidget);
    expect(first.top < second.top && second.top < third.top, isTrue);
  });

  testWidgets('renders only the slots the caller supplies', (tester) async {
    await tester.pumpWidget(_host(SldsButtonDock(
      primary: SldsButtonDockAction(label: 'Continue', onPressed: () {}),
    )));

    expect(find.byType(SldsButton), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('collapses when no action is supplied', (tester) async {
    await tester.pumpWidget(_host(const SldsButtonDock()));

    expect(find.byType(SldsButton), findsNothing);
    expect(tester.getSize(find.byType(SldsButtonDock)), Size.zero);
  });

  testWidgets('never exceeds a narrower parent bound', (tester) async {
    await tester.pumpWidget(_host(SizedBox(
      width: 320,
      child: SldsButtonDock(
        primary: SldsButtonDockAction(label: 'Continue', onPressed: () {}),
      ),
    )));

    expect(tester.getSize(find.byType(SldsButtonDock)).width, 320);
  });
}
