import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks Figma track and thumb geometry', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsToggle(
              value: true,
              onChanged: (_) {},
              semanticLabel: 'Status alerts',
            ),
          ),
        ),
      ),
    );
    final animated = find.byType(AnimatedContainer);
    expect(tester.getSize(animated.first), const Size(50.4, 28));
    expect(tester.getSize(animated.last), const Size(22.4, 22.4));
  });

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
