import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Figma layouts',
  type: SldsCookieConsent,
  path: '[Navigation]/Cookie',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1009-30715',
)
Widget cookieConsentUseCase(BuildContext context) => Column(
  mainAxisSize: MainAxisSize.min,
  children: [
    for (final type in SldsCookieConsentType.values) ...[
      SldsCookieConsent(
        type: type,
        title: type == SldsCookieConsentType.minimal
            ? null
            : '🍪 We use cookies!',
        body: type == SldsCookieConsentType.minimal
            ? 'We use cookies to analyze our traffic and create a smooth user experience.'
            : 'Hi, this website uses essential cookies to ensure its proper operation and tracking cookies to understand how you interact with it. The latter will be set only after consent. Let me choose',
        footer: type == SldsCookieConsentType.minimal
            ? null
            : 'Closing this modal default settings will be saved.',
        rejectLabel: type == SldsCookieConsentType.minimal
            ? 'Reject'
            : 'Reject all',
        acceptLabel: type == SldsCookieConsentType.minimal
            ? 'Allow'
            : 'Accept all',
        preferencesLabel: 'Preferences',
        closeLabel: 'Close',
        onReject: () {},
        onAccept: () {},
        onPreferences: () {},
        onClose: () {},
        preferences: type == SldsCookieConsentType.expanded
            ? [
                SldsCookiePreference(
                  label: 'Strictly Necessary',
                  value: true,
                  required: true,
                ),
                SldsCookiePreference(label: 'Performance', value: false),
                SldsCookiePreference(label: 'Targeting', value: false),
                SldsCookiePreference(label: 'Functionality', value: false),
                SldsCookiePreference(label: 'Unclassified', value: false),
              ]
            : const [],
      ),
      const SizedBox(height: 16),
    ],
  ],
);
