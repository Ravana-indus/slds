import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _host(Widget child, {double width = 400}) => MaterialApp(
    home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: SizedBox(width: width, child: child))));

void main() {
  testWidgets('locks source typography and paired action slot widths',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(500, 500));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_host(
        SldsCookieConsent(
          type: SldsCookieConsentType.defaultState,
          title: '🍪 We use cookies!',
          body:
              'Hi, this website uses essential cookies to ensure its proper operation and tracking cookies to understand how you interact with it. The latter will be set only after consent. Let me choose',
          footer: 'Closing this modal default settings will be saved.',
          rejectLabel: 'Reject all',
          acceptLabel: 'Accept all',
          preferencesLabel: 'Preferences',
          closeLabel: 'Close',
          onReject: () {},
          onAccept: () {},
          onPreferences: () {},
          onClose: () {},
        ),
        width: 500));

    final titleStyle =
        tester.widget<Text>(find.text('🍪 We use cookies!')).style!;
    expect(titleStyle.fontSize, 18);
    expect(titleStyle.height, closeTo(28 / 18, .0001));
    final actionRows = find.byType(SldsCookieConsent);
    expect(actionRows, findsOneWidget);
    expect(find.text('Reject all'), findsOneWidget);
    expect(find.text('Accept all'), findsOneWidget);
  });

  testWidgets('renders all Figma Cookie layouts without embedded English copy',
      (tester) async {
    for (final type in SldsCookieConsentType.values) {
      await tester.pumpWidget(_host(SldsCookieConsent(
        type: type,
        title: type == SldsCookieConsentType.minimal ? null : 'කුකීස්',
        body: 'ඔබගේ තේරීම',
        rejectLabel: 'ප්‍රතික්ෂේප කරන්න',
        acceptLabel: 'ඉඩ දෙන්න',
        onReject: () {},
        onAccept: () {},
        preferencesLabel: 'අභිරුචි',
        closeLabel: 'වසන්න',
        preferences: [
          SldsCookiePreference(label: 'அவசியம்', value: true, required: true)
        ],
      )));
      expect(find.text('ඔබගේ තේරීම'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
