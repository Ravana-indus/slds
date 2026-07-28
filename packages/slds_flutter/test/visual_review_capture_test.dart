import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _app(Widget child, {required Size size}) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: Center(child: SizedBox.fromSize(size: size, child: child)),
        ),
      ),
    );

void main() {
  testWidgets('service card visual review capture', (tester) async {
    await tester.binding.setSurfaceSize(const Size(432, 312));
    await tester.pumpWidget(_app(
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final state in SldsServiceCardVisualState.values)
            SldsServiceCard(
              title: 'Service Name',
              description: 'Enter the description text',
              slot: const Icon(Icons.description_outlined),
              badge: const SldsBadge(
                  label: 'Success', type: SldsBadgeType.success),
              trailing: const Icon(Icons.chevron_right),
              visualState: state,
            ),
        ],
      ),
      size: const Size(432, 312),
    ));
    await expectLater(find.byType(Scaffold),
        matchesGoldenFile('goldens/visual_review_service_card.png'));
  });

  testWidgets('table block visual review capture', (tester) async {
    await tester.binding.setSurfaceSize(const Size(240, 127));
    await tester.pumpWidget(_app(
      const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SldsTableBlock(
              label: 'Header label', type: SldsTableBlockType.header),
          SldsTableBlock(label: 'Cell label', type: SldsTableBlockType.cell),
        ],
      ),
      size: const Size(240, 127),
    ));
    await expectLater(find.byType(Scaffold),
        matchesGoldenFile('goldens/visual_review_table_block.png'));
  });

  testWidgets('list item visual review capture', (tester) async {
    await tester.binding.setSurfaceSize(const Size(432, 312));
    await tester.pumpWidget(_app(
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final state in SldsListItemVisualState.values)
            SldsListItem(
              title: 'List Name',
              description: 'Enter the description text',
              leading: const Icon(Icons.business_center_outlined),
              badge: const SldsBadge(label: 'New', type: SldsBadgeType.success),
              trailing: const Icon(Icons.chevron_right),
              visualState: state,
            ),
        ],
      ),
      size: const Size(432, 312),
    ));
    await expectLater(find.byType(Scaffold),
        matchesGoldenFile('goldens/visual_review_list_item.png'));
  });

  testWidgets('accordion visual review capture', (tester) async {
    await tester.binding.setSurfaceSize(const Size(432, 268));
    await tester.pumpWidget(_app(
      const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SldsAccordion(
              title: 'Accordion title', child: Text('Accordion body text')),
          SldsAccordion(
              title: 'Accordion title',
              expanded: true,
              child: Text('Accordion body text')),
        ],
      ),
      size: const Size(432, 268),
    ));
    await expectLater(find.byType(Scaffold),
        matchesGoldenFile('goldens/visual_review_accordion.png'));
  });
}
