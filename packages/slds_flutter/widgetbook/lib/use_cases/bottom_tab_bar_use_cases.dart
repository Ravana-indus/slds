import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Five destinations',
  type: SldsBottomTabBar,
  path: '[Navigation]/Bottom Tab Bar',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=342-584',
)
Widget bottomTabBarUseCase(BuildContext context) => SldsBottomTabBar(
  selectedIndex: 0,
  pressedIndex: 4,
  items: [
    SldsBottomTabItem(
      label: 'Home',
      icon: const Icon(Icons.home),
      onPressed: () {},
    ),
    SldsBottomTabItem(
      label: 'Search',
      icon: const Icon(Icons.search),
      onPressed: () {},
    ),
    SldsBottomTabItem(
      label: 'Saved',
      icon: const Icon(Icons.bookmark),
      onPressed: () {},
    ),
    SldsBottomTabItem(
      label: 'Inbox',
      icon: const Icon(Icons.mail),
      badgeLabel: '2',
      onPressed: () {},
    ),
    SldsBottomTabItem(
      label: 'More',
      icon: const Icon(Icons.menu),
      onPressed: () {},
    ),
  ],
);
