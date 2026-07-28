import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Desktop',
  type: SldsMainNavigation,
  path: '[Navigation]/Main Navigation',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1017-32750',
)
Widget mainNavigationDesktopUseCase(BuildContext context) => SldsMainNavigation(
  type: SldsMainNavigationType.desktop,
  logo: const Icon(Icons.account_balance),
  title: 'Ministry Name',
  items: [
    for (final label in ['Navigation 01', 'Navigation 02', 'Navigation 03'])
      SldsMainNavigationItem(
        label: label,
        trailing: const Icon(Icons.keyboard_arrow_down),
        onPressed: () {},
      ),
  ],
);

@widgetbook.UseCase(
  name: 'Mobile',
  type: SldsMainNavigation,
  path: '[Navigation]/Main Navigation',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1017-32750',
)
Widget mainNavigationMobileUseCase(BuildContext context) => SldsMainNavigation(
  type: SldsMainNavigationType.mobile,
  logo: const Icon(Icons.account_balance),
  title: 'Ministry Name',
  menuIcon: const Icon(Icons.menu),
  menuSemanticLabel: 'Open navigation',
  onMenuPressed: () {},
);
