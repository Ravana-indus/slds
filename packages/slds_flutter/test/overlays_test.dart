import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

/// Host with the SLDS theme mounted *below* the Navigator, which is where an
/// app that wraps its home screen would put it. Overlays build above the
/// Navigator, so this is the arrangement that catches an overlay losing the
/// app's tokens.
Widget _host({required SldsTokenSet tokens, required Widget child}) =>
    MaterialApp(home: SldsTheme(data: tokens, child: child));

void main() {
  testWidgets('dialog returns the popped result', (tester) async {
    String? result;

    await tester.pumpWidget(_host(
      tokens: SldsTokenSet.light(),
      child: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: SldsButton.label(
              label: 'Open',
              onPressed: () async {
                result = await showSldsDialog<String>(
                  context: context,
                  builder: (dialogContext) => SldsConfirmationDialog(
                    title: 'Discard changes?',
                    description: 'Your edits will be lost.',
                    confirmAction: SldsButton.label(
                      label: 'Discard',
                      onPressed: () =>
                          Navigator.of(dialogContext).pop('discarded'),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    ));

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.text('Discard changes?'), findsOneWidget);

    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(find.text('Discard changes?'), findsNothing);
    expect(result, 'discarded');
  });

  testWidgets('dialog keeps the caller tokens across the Navigator boundary',
      (tester) async {
    const brand = Color(0xff8d153a);
    final branded = SldsTokenSet.light().copyWith(
      colors: SldsColorTokens.light().copyWith(buttonPrimaryBackground: brand),
    );

    await tester.pumpWidget(_host(
      tokens: branded,
      child: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: SldsButton.label(
              label: 'Open',
              onPressed: () => showSldsDialog<void>(
                context: context,
                builder: (_) => SldsButton.label(
                  label: 'Inside',
                  onPressed: () {},
                ),
              ),
            ),
          ),
        ),
      ),
    ));

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    // Without the token capture the dialog would fall back to light tokens and
    // render the default gold here.
    final inside = tester.widget<AnimatedContainer>(
      find
          .ancestor(
            of: find.text('Inside'),
            matching: find.byType(AnimatedContainer),
          )
          .first,
    );
    expect((inside.decoration! as BoxDecoration).color, brand);
  });

  testWidgets('bottom sheet returns its result and dismisses', (tester) async {
    int? picked;

    await tester.pumpWidget(_host(
      tokens: SldsTokenSet.light(),
      child: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: SldsButton.label(
              label: 'Open',
              onPressed: () async {
                picked = await showSldsBottomSheet<int>(
                  context: context,
                  builder: (sheetContext) => SldsBottomSheet(
                    title: 'Choose a district',
                    onClose: () => Navigator.of(sheetContext).pop(),
                    closeSemanticLabel: 'Close',
                    child: SldsButton.label(
                      label: 'Colombo',
                      onPressed: () => Navigator.of(sheetContext).pop(1),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    ));

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.text('Choose a district'), findsOneWidget);

    await tester.tap(find.text('Colombo'));
    await tester.pumpAndSettle();
    expect(find.text('Choose a district'), findsNothing);
    expect(picked, 1);
  });

  testWidgets('snackbar auto-dismisses after its duration', (tester) async {
    await tester.pumpWidget(_host(
      tokens: SldsTokenSet.light(),
      child: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: SldsButton.label(
              label: 'Notify',
              onPressed: () => showSldsSnackbar(
                context: context,
                duration: const Duration(seconds: 4),
                child: const SldsSnackbar(title: 'Application submitted'),
              ),
            ),
          ),
        ),
      ),
    ));

    await tester.tap(find.text('Notify'));
    await tester.pump();
    expect(find.text('Application submitted'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Application submitted'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Application submitted'), findsNothing);
  });

  testWidgets('snackbar can be dismissed early and only once', (tester) async {
    late SldsSnackbarController controller;

    await tester.pumpWidget(_host(
      tokens: SldsTokenSet.light(),
      child: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: SldsButton.label(
              label: 'Notify',
              onPressed: () => controller = showSldsSnackbar(
                context: context,
                child: const SldsSnackbar(title: 'Saved'),
              ),
            ),
          ),
        ),
      ),
    ));

    await tester.tap(find.text('Notify'));
    await tester.pump();
    expect(find.text('Saved'), findsOneWidget);

    controller.dismiss();
    // A second dismiss must not throw by removing the entry twice, and the
    // pending timer must not fire against a removed entry either.
    controller.dismiss();
    await tester.pump();
    expect(find.text('Saved'), findsNothing);

    await tester.pump(const Duration(seconds: 10));
    expect(tester.takeException(), isNull);
  });

  testWidgets('a persistent snackbar stays until dismissed', (tester) async {
    late SldsSnackbarController controller;

    await tester.pumpWidget(_host(
      tokens: SldsTokenSet.light(),
      child: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: SldsButton.label(
              label: 'Notify',
              onPressed: () => controller = showSldsSnackbar(
                context: context,
                duration: null,
                child: const SldsSnackbar(title: 'Uploading'),
              ),
            ),
          ),
        ),
      ),
    ));

    await tester.tap(find.text('Notify'));
    await tester.pump();
    await tester.pump(const Duration(minutes: 1));
    expect(find.text('Uploading'), findsOneWidget);

    controller.dismiss();
    await tester.pump();
    expect(find.text('Uploading'), findsNothing);
  });
}
