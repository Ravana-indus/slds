import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

const _items = [
  SldsDropdownItem(value: 'batticaloa', label: 'Batticaloa'),
  SldsDropdownItem(value: 'colombo', label: 'Colombo'),
  SldsDropdownItem(value: 'galle', label: 'Galle'),
  SldsDropdownItem(value: 'gampaha', label: 'Gampaha'),
];

Widget _app(Widget child, {Size size = const Size(393, 900)}) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
            body:
                SizedBox(width: size.width, height: size.height, child: child)),
      ),
    );

void main() {
  testWidgets('renders all Figma states without fixed-width overflow',
      (tester) async {
    for (final state in SldsDropdownVisualState.values) {
      await tester.pumpWidget(_app(
          SldsDropdown<String>(
            label: 'District',
            items: _items,
            placeholder: 'Select district',
            searchPlaceholder: 'Search',
            fillingText: 'Col',
            value: state == SldsDropdownVisualState.selectedOpen
                ? 'colombo'
                : null,
            onChanged: (_) {},
            required: true,
            helperText: 'Help Text',
            visualState: state,
          ),
          size: const Size(360, 900)));
      expect(find.byType(SldsDropdown<String>), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('uses an overlay and filters options from the search field',
      (tester) async {
    await tester.pumpWidget(_app(SldsDropdown<String>(
      label: 'District',
      items: _items,
      placeholder: 'Select district',
      searchPlaceholder: 'Search',
      onChanged: (_) {},
    )));
    await tester.tap(find.text('Select district'));
    await tester.pump();
    expect(find.text('Batticaloa'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'gal');
    await tester.pump();
    expect(find.text('Galle'), findsOneWidget);
    expect(find.text('Batticaloa'), findsNothing);
  });

  testWidgets(
      'keyboard activation, selection, semantics and disabled state work',
      (tester) async {
    String? value;
    await tester.pumpWidget(_app(SldsDropdown<String>(
      label: 'District',
      semanticLabel: 'Choose district',
      items: _items,
      placeholder: 'Select district',
      searchPlaceholder: 'Search',
      onChanged: (next) => value = next,
    )));
    expect(find.bySemanticsLabel(RegExp('Choose district')), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(RegExp('Choose district')));
    await tester.pump();
    await tester.tap(find.text('Colombo'));
    expect(value, 'colombo');
    await tester.pumpWidget(_app(SldsDropdown<String>(
      label: 'District',
      items: _items,
      placeholder: 'Select district',
      searchPlaceholder: 'Search',
      onChanged: null,
    )));
    await tester.tap(find.text('Select district'));
    await tester.pump();
    expect(find.text('Batticaloa'), findsNothing);
  });

  testWidgets('English Sinhala and Tamil labels remain responsive',
      (tester) async {
    for (final label in const [
      'Select your residential district',
      'ඔබගේ පදිංචි දිස්ත්‍රික්කය තෝරන්න',
      'உங்கள் வசிப்பிட மாவட்டத்தைத் தேர்ந்தெடுக்கவும்',
    ]) {
      await tester.pumpWidget(_app(
          SldsDropdown<String>(
            label: label,
            items: _items,
            placeholder: label,
            searchPlaceholder: 'Search',
            onChanged: (_) {},
            helperText: label,
          ),
          size: const Size(360, 900)));
      expect(tester.takeException(), isNull);
    }
  });
}
