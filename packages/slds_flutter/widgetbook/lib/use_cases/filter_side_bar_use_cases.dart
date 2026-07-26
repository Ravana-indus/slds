import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Composed filters',
  type: SldsFilterSideBar,
  path: '[Input]/Filter Side Bar',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1164-7120',
)
Widget filterSideBarUseCase(BuildContext context) => SldsFilterSideBar(
  title: 'Filters',
  sections: [
    SldsFilterSideBarSection(
      label: 'Filter One',
      clearLabel: 'Clear',
      onClear: () {},
      child: SldsFilterDropdown<String>(
        options: _options,
        selectedValues: const {},
        onSelectionChanged: (_) {},
        cancelLabel: 'Cancel',
        applyLabel: 'Apply',
        closeSemanticLabel: 'Close filter',
        width: 328,
      ),
    ),
    SldsFilterSideBarSection(
      label: 'Filter Three',
      clearLabel: 'Clear',
      onClear: () {},
      child: Wrap(
        children: const [
          SldsCheckButton(label: 'Option One', selected: true),
          SldsCheckButton(label: 'Option Two', selected: false),
        ],
      ),
    ),
  ],
);

const _options = [
  SldsFilterDropdownOption(value: 'one', label: 'Option One'),
  SldsFilterDropdownOption(value: 'two', label: 'Option Two'),
];
