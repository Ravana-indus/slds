import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

/// Components must survive the platform accessibility text sizes users can
/// actually set. Android allows up to 2.0x and iOS's largest accessibility
/// size lands near 3.1x; a fixed-height container clips its label long before
/// that, which is why this suite pumps every text-bearing component at 2.0x.
///
/// A failure here is a real clipped label, not a cosmetic difference.
///
/// Controls that render no visible text of their own (Toggle, Checkbox and
/// Radio's box, the Step Indicator bar) are out of scope: they have nothing to
/// clip, and their fixed sizes are the Figma control geometry.
Widget _host(Widget child, double scale) => MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(scale)),
        child: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            // A phone-width viewport, so overflow reflects real usage.
            // Unbounded height, so a component whose internal Column is
            // mainAxisSize.max reports its intrinsic height rather than
            // simply filling the viewport.
            body: SingleChildScrollView(
              child: SizedBox(
                key: const ValueKey('probe'),
                width: 393,
                child: child,
              ),
            ),
          ),
        ),
      ),
    );

typedef _Case = (String name, Widget Function() build);

final _cases = <_Case>[
  ('Button', () => SldsButton.label(label: 'Save changes', onPressed: () {})),
  (
    'Button/extraLarge',
    () => SldsButton.label(
          label: 'Save changes',
          size: SldsButtonSize.extraLarge,
          onPressed: () {},
        )
  ),
  (
    'ButtonDock',
    () => SldsButtonDock(
          primary: SldsButtonDockAction(label: 'Save changes', onPressed: () {}),
          secondary:
              SldsButtonDockAction(label: 'Save as draft', onPressed: () {}),
        )
  ),
  (
    'Input',
    () => const SldsInput(
          label: 'Email address',
          placeholder: 'info@example.com',
          helperText: 'We only use this to contact you.',
        )
  ),
  (
    'Input/compact',
    () => const SldsInput(
          label: 'Email address',
          placeholder: 'info@example.com',
          size: SldsInputSize.compact,
        )
  ),
  (
    'Dropdown',
    () => SldsDropdown<String>(
          label: 'District',
          placeholder: 'Select district',
          items: const [SldsDropdownItem(value: 'c', label: 'Colombo')],
          onChanged: (_) {},
        )
  ),
  (
    'SearchBar',
    () => const SldsSearchBar(
          placeholder: 'Search services',
          device: SldsSearchBarDevice.mobile,
        )
  ),
  (
    'Snackbar',
    () => const SldsSnackbar(
          title: 'Application submitted',
          description: 'Reference number 2026-04-118',
        )
  ),
  (
    'NotificationBanner',
    () => const SldsNotificationBanner(
          message: 'We will contact you within three working days.',
          variant: SldsNotificationBannerVariant.success,
        )
  ),
  (
    'Badge',
    () => const SldsBadge(label: 'In review', type: SldsBadgeType.inReview)
  ),
  ('Tag', () => const SldsTag(label: 'Approved')),
  (
    'ListItem',
    () => const SldsListItem(
          title: 'National Identity Card',
          description: 'Department for Registration of Persons',
        )
  ),
  (
    'ServiceCard',
    () => const SldsServiceCard(
          title: 'Passport renewal',
          description: 'Department of Immigration and Emigration',
        )
  ),
  (
    'Accordion',
    () => const SldsAccordion(
          title: 'What documents do I need?',
          child: Text('Bring your National Identity Card.'),
        )
  ),
  (
    'Checkbox',
    () => SldsCheckbox(
          value: true,
          onChanged: (_) {},
          label: 'I confirm the information is accurate',
        )
  ),
  (
    'Radio',
    () => SldsRadio<int>(
          value: 1,
          groupValue: 1,
          onChanged: (_) {},
          label: 'Sri Lankan citizen',
        )
  ),
  (
    'TextArea',
    () => const SldsTextArea(
          label: 'Additional details',
          placeholder: 'Tell us more',
        )
  ),
  (
    'SummaryList',
    () => const SldsSummaryList(
          items: [
            SldsSummaryItem(
              label: 'Full name',
              value: 'Kamal Perera Wickramasinghe',
            ),
          ],
        )
  ),
];

Future<double> _heightAt(
  WidgetTester tester,
  Widget Function() build,
  double scale,
) async {
  // Measured under unbounded height (see _host), so this is the component's
  // intrinsic height rather than whatever the viewport happens to be.
  await tester.pumpWidget(_host(build(), scale));
  await tester.pump();
  return tester.getSize(find.byKey(const ValueKey('probe'))).height;
}

void main() {
  for (final (name, build) in _cases) {
    testWidgets('$name survives 2x text scaling', (tester) async {
      await tester.pumpWidget(_host(build(), 2));
      await tester.pump();
      final error = tester.takeException();
      expect(
        error,
        isNull,
        reason: '$name overflows at 2.0x text scale: $error',
      );
    });

    testWidgets('$name reflows rather than clipping at 3x', (tester) async {
      // 3x is near iOS's largest accessibility size and is past the point
      // where any of these components' Figma heights can still contain their
      // text, so a height that has not moved means the text is being clipped.
      final base = await _heightAt(tester, build, 1);
      tester.takeException();
      final scaled = await _heightAt(tester, build, 3);
      tester.takeException();

      expect(
        scaled,
        greaterThan(base),
        reason: '$name keeps a fixed height ($base at 1x, $scaled at 3x), so '
            'its text is clipped rather than reflowed at accessibility sizes.',
      );
    });
  }
}
