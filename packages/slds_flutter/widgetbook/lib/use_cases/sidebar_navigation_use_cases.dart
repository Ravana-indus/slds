import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Expanded and collapsed',
  type: SldsSidebarNavigation,
  path: '[Navigation]/Sidebar Navigation',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=959-4570',
)
Widget sidebarNavigationUseCase(BuildContext context) => SizedBox(
  height: 720,
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(child: _sidebar(SldsSidebarNavigationType.expanded)),
      const SizedBox(width: 24),
      _sidebar(SldsSidebarNavigationType.collapsed),
      const SizedBox(width: 24),
      _sidebar(SldsSidebarNavigationType.collapsed, showTooltips: false),
    ],
  ),
);

Widget _sidebar(SldsSidebarNavigationType type, {bool showTooltips = true}) =>
    SldsSidebarNavigation(
      type: type,
      logo: const DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.all(Radius.circular(4)),
        ),
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(Icons.local_florist, color: Colors.white),
        ),
      ),
      title: 'Ministry Name',
      search: type == SldsSidebarNavigationType.expanded
          ? const TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search',
              ),
            )
          : const Icon(Icons.search),
      sections: [
        SldsSidebarNavigationSection(
          title: 'Primary Section',
          items: [
            SldsSidebarNavigationItem(
              label: 'Dashboards',
              semanticLabel: 'Dashboards',
              selected: true,
              icon: const Icon(Icons.dashboard_outlined),
              onPressed: () {},
            ),
            SldsSidebarNavigationItem(
              label: 'Profile',
              semanticLabel: 'Profile',
              icon: const Icon(Icons.person_outline),
              onPressed: () {},
            ),
          ],
        ),
      ],
      account: const Text('Account'),
      showTooltips: showTooltips,
    );
