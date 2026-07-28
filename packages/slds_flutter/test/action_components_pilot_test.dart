import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _host(Widget child) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: Center(child: child)),
      ),
    );

void main() {
  testWidgets('Floating Action Button supports every Figma type and state',
      (tester) async {
    for (final variant in SldsFloatingActionButtonVariant.values) {
      for (final state in SldsButtonState.values) {
        await tester.pumpWidget(
          _host(
            SldsFloatingActionButton(
              icon: const Icon(Icons.add, size: 80),
              semanticLabel: 'Add',
              onPressed: () {},
              variant: variant,
              visualState: state,
            ),
          ),
        );
        expect(tester.takeException(), isNull);
        expect(
          tester.getSize(
            find.descendant(
              of: find.byType(SldsFloatingActionButton),
              matching: find.byType(Container),
            ),
          ),
          const Size.square(56),
        );
        expect(
          find.descendant(
            of: find.byType(SldsFloatingActionButton),
            matching: find.byType(FittedBox),
          ),
          state == SldsButtonState.loading ? findsNothing : findsOneWidget,
        );
      }
    }
  });

  testWidgets('Link button applies the Figma 16/20 text style', (tester) async {
    await tester.pumpWidget(
      _host(
        SldsLinkButton(
          label: 'View details',
          onPressed: () {},
          visualState: SldsLinkButtonState.hover,
        ),
      ),
    );
    final style = tester.widget<Text>(find.text('View details')).style!;
    expect(style.fontSize, 16);
    expect(style.height, 1.25);
    expect(style.decoration, TextDecoration.underline);
  });

  testWidgets('Action groups retain source reference widths and clamp safely',
      (tester) async {
    await tester.pumpWidget(
      _host(
        SldsButtonGroup(
          children: [SldsButton.label(label: 'Edit', onPressed: () {})],
        ),
      ),
    );
    expect(
      tester.getSize(
        find
            .descendant(
              of: find.byType(SldsButtonGroup),
              matching: find.byType(Container),
            )
            .first,
      ),
      const Size(464, 36),
    );

    await tester.pumpWidget(
      _host(
        SizedBox(
          width: 120,
          child: SldsButtonGroup(
            variant: SldsButtonGroupVariant.icon,
            children: [const SizedBox()],
          ),
        ),
      ),
    );
    expect(
      tester.getSize(
        find
            .descendant(
              of: find.byType(SldsButtonGroup),
              matching: find.byType(Container),
            )
            .first,
      ),
      const Size(120, 36),
    );
  });

  testWidgets('Bulk action and action menu expose their nested action slots',
      (tester) async {
    await tester.pumpWidget(
      _host(
        SldsBulkActionBar(
          leadingIconAction: const Icon(Icons.delete_outline),
          primaryAction: const Text('Apply'),
          trailingIconAction: const Icon(Icons.more_horiz),
        ),
      ),
    );
    expect(tester.getSize(find.byType(Container)), const Size(800, 52));
    expect(find.text('Apply'), findsOneWidget);

    await tester.pumpWidget(
      _host(
        SldsActionMenu(
          destructiveAction: const Text('Delete'),
          editingAction: const Text('Edit'),
          stateChangingAction: const Text('Archive'),
          navigationAction: const Text('Details'),
          workflowAction: const Text('Assign'),
        ),
      ),
    );
    expect(tester.getSize(find.byType(Container)).width, 240);
    for (final label in ['Delete', 'Edit', 'Archive', 'Details', 'Assign']) {
      expect(find.text(label), findsOneWidget);
    }
  });
}
