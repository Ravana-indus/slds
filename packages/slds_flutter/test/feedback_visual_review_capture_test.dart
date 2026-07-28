import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _app(Widget child, Size size) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
            body: Center(child: SizedBox.fromSize(size: size, child: child))),
      ),
    );

void main() {
  testWidgets('dialog capture', (tester) async {
    const size = Size(324, 202);
    await tester.binding.setSurfaceSize(size);
    await tester.pumpWidget(_app(
        const SldsDialog(
          title: 'Basic dialog title',
          message:
              'A dialog is a modal window that appears in front of app content to provide critical information or ask for a decision',
          secondaryAction: SldsButton(
              label: 'Cancel',
              variant: SldsButtonVariant.secondary,
              size: SldsButtonSize.medium),
          primaryAction:
              SldsButton(label: 'Continue', size: SldsButtonSize.medium),
        ),
        size));
    await expectLater(find.byType(Scaffold),
        matchesGoldenFile('goldens/feedback_dialog.png'));
  });

  testWidgets('state and error captures', (tester) async {
    const size = Size(393, 1200);
    await tester.binding.setSurfaceSize(size);
    await tester.pumpWidget(_app(
      SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SldsEmptyState(
              illustration: Icon(Icons.create_new_folder_outlined, size: 120),
              title: 'No documents added yet',
              description:
                  'Your uploaded documents will appear here once added.',
              action: SldsButton.label(label: 'Add Document'),
            ),
            for (final type in SldsErrorStateType.values)
              SldsErrorState(
                type: type,
                illustration: Icon(Icons.error_outline, size: 120),
                title: type == SldsErrorStateType.maintenance
                    ? 'System is down for Maintenance'
                    : 'Page state',
                description: 'Please try again later.',
                action: type == SldsErrorStateType.maintenance
                    ? null
                    : SldsButton.label(label: 'Go to Home'),
              ),
          ],
        ),
      ),
      size,
    ));
    await expectLater(find.byType(Scaffold),
        matchesGoldenFile('goldens/feedback_states.png'));
  });

  testWidgets('spinner and notification capture', (tester) async {
    const size = Size(500, 432);
    await tester.binding.setSurfaceSize(size);
    await tester.pumpWidget(_app(
      SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SldsLoadingSpinner(label: 'Loading...'),
            for (final variant in SldsNotificationBannerVariant.values)
              SldsNotificationBanner(
                message: 'Your changes have been saved successfully.',
                variant: variant,
                actionLabel: 'View details',
                onAction: () {},
                onDismiss: () {},
              ),
          ],
        ),
      ),
      size,
    ));
    await expectLater(find.byType(Scaffold),
        matchesGoldenFile('goldens/feedback_notifications.png'));
  });

  testWidgets('panel and summary capture', (tester) async {
    const size = Size(880, 500);
    await tester.binding.setSurfaceSize(size);
    await tester.pumpWidget(_app(
      SldsPanel(
        title: 'Application Complete',
        message:
            'Your submission was successful. We have sent a comprehensive receipt confirmation to your registered email address.',
        referenceLabel: 'Your Reference Number',
        reference: 'HDJ2-123F-99XA',
        actionLabel: 'Go to Homepage',
      ),
      size,
    ));
    await expectLater(find.byType(Scaffold),
        matchesGoldenFile('goldens/feedback_panel_summary.png'));
  });

  testWidgets('summary box capture', (tester) async {
    const size = Size(880, 300);
    await tester.binding.setSurfaceSize(size);
    await tester.pumpWidget(_app(
      const SldsSummaryBox(
        title: 'Important Notice',
        message:
            'Please ensure you bring your verified biometric identification document and proof of address to your scheduled face-to-face appointment.',
      ),
      size,
    ));
    await expectLater(find.byType(Scaffold),
        matchesGoldenFile('goldens/feedback_summary_box.png'));
  });
}
