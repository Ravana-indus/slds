import 'dart:ui' show SemanticsFlag;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

/// Every interactive element must expose a button role and an accessible name.
/// A bare InkWell or GestureDetector satisfies neither, so it reads to a
/// screen reader as undifferentiated text — the gap this suite guards.
Widget _host(Widget child) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: Center(child: child)),
      ),
    );

void main() {
  testWidgets('Icon Card exposes a labelled button role', (tester) async {
    final handle = tester.ensureSemantics();

    await tester.pumpWidget(_host(SldsIconCard(
      title: 'Passport services',
      description: 'Apply or renew',
      onTap: () {},
    )));

    expect(
      find.bySemanticsLabel('Passport services. Apply or renew'),
      findsOneWidget,
    );
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));

    handle.dispose();
  });

  testWidgets('a non-interactive Icon Card is not announced as a button',
      (tester) async {
    final handle = tester.ensureSemantics();

    await tester.pumpWidget(_host(
      const SldsIconCard(title: 'Passport services'),
    ));

    final node = tester.getSemantics(find.bySemanticsLabel('Passport services'));
    expect(node.hasFlag(SemanticsFlag.isButton), isFalse);

    handle.dispose();
  });

  testWidgets('Cookie Consent actions expose button roles', (tester) async {
    final handle = tester.ensureSemantics();

    await tester.pumpWidget(_host(SldsCookieConsent(
      type: SldsCookieConsentType.values.first,
      title: 'We use cookies',
      body: 'We use cookies to improve this service.',
      acceptLabel: 'Accept all',
      rejectLabel: 'Reject non-essential',
      onAccept: () {},
      onReject: () {},
    )));

    for (final label in ['Accept all', 'Reject non-essential']) {
      final node = tester.getSemantics(find.bySemanticsLabel(label));
      expect(
        node.hasFlag(SemanticsFlag.isButton),
        isTrue,
        reason: '"$label" is tappable but is not announced as a button',
      );
    }
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));

    handle.dispose();
  });

  testWidgets('Icon Card never renders a hardcoded English badge',
      (tester) async {
    // The "NEW" flag used to be a baked-in English string; it now requires a
    // localized label from the caller.
    await tester.pumpWidget(_host(const SldsIconCard(
      title: 'Passport services',
      variant: SldsIconCardVariant.quickAction,
      isNew: true,
    )));
    expect(find.text('NEW'), findsNothing);

    await tester.pumpWidget(_host(const SldsIconCard(
      title: 'Passport services',
      variant: SldsIconCardVariant.quickAction,
      isNew: true,
      newBadgeLabel: 'නව',
    )));
    expect(find.text('නව'), findsOneWidget);
  });
}
