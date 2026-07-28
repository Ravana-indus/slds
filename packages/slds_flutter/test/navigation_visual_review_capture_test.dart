import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _app(Widget child, Size size) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: Center(child: SizedBox.fromSize(size: size, child: child)),
        ),
      ),
    );

void main() {
  testWidgets('navigation and overlay visual review capture', (tester) async {
    const size = Size(960, 1000);
    await tester.binding.setSurfaceSize(size);
    await tester.pumpWidget(_app(
      SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SldsBottomTabBar(
              selectedIndex: 0,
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
            ),
            const SizedBox(height: 16),
            SldsBreadcrumbs(items: [
              SldsBreadcrumbItem(
                label: 'Home',
                leading: const Icon(Icons.home_outlined),
                onPressed: () {},
              ),
              const SldsBreadcrumbItem(label: 'Services'),
              const SldsBreadcrumbItem(
                label: 'Current page',
                state: SldsBreadcrumbState.current,
              ),
            ]),
            const SizedBox(height: 16),
            const SldsHeader(pageTitle: 'Page Title'),
            const SizedBox(height: 16),
            const SldsHeader(
              pageTitle: 'Page Title',
              state: SldsHeaderState.progress,
            ),
            const SizedBox(height: 16),
            SldsConfirmationDialog(
              title: 'Do you want to delete your information?',
              description:
                  'Do you really want to delete your information permanently. This process cannot be undone.',
              cancelAction: SldsButton.label(
                label: 'Cancel',
                variant: SldsButtonVariant.secondary,
                onPressed: () {},
              ),
              confirmAction:
                  SldsButton.label(label: 'Yes, Delete', onPressed: () {}),
            ),
            const SizedBox(height: 16),
            SldsPopover(
              variant: SldsPopoverVariant.advance,
              title: 'This is an advance popover',
              description: 'Additional contextual information.',
              secondaryAction: SldsButton.label(
                label: 'Got it',
                variant: SldsButtonVariant.secondary,
                onPressed: () {},
              ),
              primaryAction:
                  SldsButton.label(label: 'Learn More', onPressed: () {}),
            ),
            const SizedBox(height: 16),
            SldsSidePanel(
              title: 'Case Detail Panel',
              bodyHeight: 900,
              onClose: () {},
              child: const Text(
                  'A side panel provides contextual information or asks for a decision.'),
              footerActions: [
                SldsButton.label(
                  label: 'Cancel',
                  variant: SldsButtonVariant.secondary,
                  onPressed: () {},
                ),
                SldsButton.label(label: 'Save Changes', onPressed: () {}),
              ],
            ),
          ],
        ),
      ),
      size,
    ));
    await expectLater(find.byType(Scaffold),
        matchesGoldenFile('goldens/navigation_overlay_review.png'));
  });
}
