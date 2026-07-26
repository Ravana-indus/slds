import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('matches every Figma Toggle property combination',
      (tester) async {
    for (final value in [false, true]) {
      for (final focused in [false, true]) {
        for (final disabled in [false, true]) {
          await tester.pumpWidget(
            MaterialApp(
              home: SldsTheme(
                data: SldsTokenSet.light(),
                child: Scaffold(
                  body: SldsToggle(
                    value: value,
                    focused: focused,
                    onChanged: disabled ? null : (_) {},
                    semanticLabel: 'Status alerts',
                  ),
                ),
              ),
            ),
          );
          expect(find.byType(SldsToggle), findsOneWidget);
          expect(tester.takeException(), isNull);
        }
      }
    }
  });

  testWidgets('exposes switch semantics and responds to keyboard activation', (
    tester,
  ) async {
    var changed = false;
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsToggle(
              value: false,
              onChanged: (_) => changed = true,
              semanticLabel: 'Status alerts',
            ),
          ),
        ),
      ),
    );
    expect(
      tester.getSemantics(find.byType(SldsToggle)),
      matchesSemantics(
        label: 'Status alerts',
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
        hasToggledState: true,
          isToggled: false),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    expect(changed, isTrue);
  });
}
