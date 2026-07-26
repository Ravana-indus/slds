import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

const _items = [
  SldsDropdownItem(value: 'batticaloa', label: 'Batticaloa'),
  SldsDropdownItem(value: 'colombo', label: 'Colombo'),
  SldsDropdownItem(value: 'galle', label: 'Galle'),
  SldsDropdownItem(value: 'gampaha', label: 'Gampaha'),
];

void main() {
  testWidgets('Dropdown preserves the frozen Figma component-set geometry',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(393, 802));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: RepaintBoundary(
            key: const Key('figma-dropdown'),
            child: ColoredBox(
              color: const Color(0xfff7f7f7),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SldsDropdown<String>(
                      label: 'District',
                      items: _items,
                      placeholder: 'Select district',
                      searchPlaceholder: 'Search',
                      onChanged: (_) {},
                      required: true,
                      helperText: 'Help Text',
                    ),
                    const SizedBox(height: 20),
                    SldsDropdown<String>(
                      label: 'District',
                      items: _items,
                      placeholder: 'Select district',
                      searchPlaceholder: 'Search',
                      fillingText: 'Col',
                      onChanged: (_) {},
                      required: true,
                      visualState: SldsDropdownVisualState.filling,
                    ),
                    const SizedBox(height: 20),
                    SldsDropdown<String>(
                      label: 'District',
                      items: _items,
                      placeholder: 'Select district',
                      searchPlaceholder: 'Search',
                      value: 'colombo',
                      onChanged: (_) {},
                      required: true,
                      visualState: SldsDropdownVisualState.selectedOpen,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ));
    await expectLater(find.byKey(const Key('figma-dropdown')),
        matchesGoldenFile('goldens/dropdown_matrix.png'));
  });
}
