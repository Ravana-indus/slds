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
  testWidgets(
      'mobile is a pill on the white surface; web is a rounded field on the '
      'page surface',
      (tester) async {
    final tokens = SldsTokenSet.light();
    for (final device in SldsSearchBarDevice.values) {
      await tester.pumpWidget(_host(SldsSearchBar(
        placeholder: 'Search',
        device: device,
      )));
      final container = tester
          .widgetList<AnimatedContainer>(find.byType(AnimatedContainer))
          .first;
      final decoration = container.decoration as BoxDecoration;
      final radius = (decoration.borderRadius as BorderRadius).topLeft.x;
      if (device == SldsSearchBarDevice.mobile) {
        expect(decoration.color, tokens.colors.surfaceCard);
        expect(radius, tokens.dimensions.radiusFull);
      } else {
        expect(decoration.color, tokens.colors.surfacePage);
        expect(radius, tokens.dimensions.radius2xl);
      }
    }
  });

  testWidgets('locks Figma device widths, field typography, and clear slot',
      (tester) async {
    const widths = {
      SldsSearchBarDevice.web: 362.0,
      SldsSearchBarDevice.mobile: 345.0,
    };
    for (final device in SldsSearchBarDevice.values) {
      await tester.pumpWidget(_host(SldsSearchBar(
        placeholder: 'Search',
        initialValue: 'Service',
        clearSemanticLabel: 'Clear search',
        visualState: SldsSearchBarState.filled,
        device: device,
      )));
      final sourceFrame = find.descendant(
        of: find.byType(SldsSearchBar),
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is Column &&
              widget.crossAxisAlignment == CrossAxisAlignment.start,
        ),
      );
      expect(tester.getSize(sourceFrame.first), Size(widths[device]!, 52));
      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.style?.fontSize, 16);
      expect(field.style?.height, closeTo(20 / 16, .0001));
      final clearSlot = find.byWidgetPredicate(
        (widget) =>
            widget is SizedBox && widget.width == 28 && widget.height == 28,
      );
      expect(tester.getSize(clearSlot), const Size(28, 28));
      expect(tester.getSize(find.byType(SldsSearchBarCloseIcon)),
          const Size(16, 16));
    }
  });

  testWidgets('renders Figma states without a fixed mobile overflow',
      (tester) async {
    for (final state in SldsSearchBarState.values) {
      await tester.pumpWidget(_host(SizedBox(
        width: 320,
        child: SldsSearchBar(
          placeholder: 'Search',
          suggestions: const ['First result', 'Second result'],
          visualState: state,
          clearSemanticLabel: 'Clear search',
        ),
      )));
      expect(tester.getSize(find.byType(SldsSearchBar)).width,
          lessThanOrEqualTo(320));
      expect(tester.getSize(find.byType(AnimatedContainer)).height, 52);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('reports query, shows suggestions, selects, and clears',
      (tester) async {
    String? query;
    String? selection;
    await tester.pumpWidget(_host(SldsSearchBar(
      placeholder: 'Search',
      clearSemanticLabel: 'Clear search',
      suggestions: const ['Sri Lanka', 'Service details'],
      onChanged: (value) => query = value,
      onSuggestionSelected: (value) => selection = value,
    )));
    await tester.enterText(find.byType(TextField), 'Sri');
    await tester.pump();
    expect(query, 'Sri');
    expect(find.text('Sri Lanka'), findsOneWidget);
    await tester.tap(find.text('Sri Lanka'));
    expect(selection, 'Sri Lanka');
    await tester.tap(find.bySemanticsLabel('Clear search'));
    await tester.pump();
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text,
        isEmpty);
  });
}
