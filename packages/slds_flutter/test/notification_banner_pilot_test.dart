import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders every Figma banner variant and performs its actions',
      (tester) async {
    for (final variant in SldsNotificationBannerVariant.values) {
      var actionCalls = 0;
      var dismissCalls = 0;
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SizedBox(
              width: 320,
              child: SldsNotificationBanner(
                message: 'සේවාව යාවත්කාලීන කර ඇත.',
                variant: variant,
                actionLabel: 'View',
                onAction: () => actionCalls++,
                onDismiss: () => dismissCalls++,
              ),
            ),
          ),
        ),
      ));
      await tester.tap(find.text('View'));
      await tester.tap(find.byIcon(Icons.close));
      expect(actionCalls, 1);
      expect(dismissCalls, 1);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('uses source typography, link color, and reference width',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SldsNotificationBanner(
            message: 'A notification message',
            variant: SldsNotificationBannerVariant.info,
            actionLabel: 'View details',
            onAction: () {},
          ),
        ),
      ),
    ));
    final message = tester.widget<Text>(find.text('A notification message'));
    expect(message.style!.fontSize, 14);
    expect(message.style!.height, closeTo(22 / 14, .0001));
    final link = tester.widget<Text>(find.text('View details'));
    final linkStyle = link.style!;
    expect(linkStyle.fontSize, 16);
    expect(linkStyle.height, 1.25);
    expect(
      tester
          .widget<TextButton>(find.byType(TextButton))
          .style!
          .foregroundColor!
          .resolve(<WidgetState>{}),
      SldsTokenSet.light().colors.textSecondary,
    );
    // 60 is now a minimum that scales with the user's text size rather than
    // a hard height; the extra 2px is content that the old fixed height was
    // clipping.
    final bannerSize = tester.getSize(find.byType(Container));
    expect(bannerSize.width, 452);
    expect(bannerSize.height, greaterThanOrEqualTo(60));
  });
}
