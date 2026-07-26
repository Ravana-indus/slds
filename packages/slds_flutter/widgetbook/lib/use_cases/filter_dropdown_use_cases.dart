import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Checkbox and radio variants',
  type: SldsFilterDropdown,
  path: '[Input]/Filter Dropdown',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1164-2067',
)
Widget filterDropdownUseCase(BuildContext context) => Wrap(
  spacing: 24,
  runSpacing: 24,
  children: [
    SldsFilterDropdown<String>(
      options: _options,
      selectedValues: const {},
      onSelectionChanged: (_) {},
      cancelLabel: 'Cancel',
      applyLabel: 'Apply',
      closeSemanticLabel: 'Close filters',
    ),
    SldsFilterDropdown<String>(
      options: _options,
      selectedValues: const {},
      selection: SldsFilterDropdownSelection.single,
      onSelectionChanged: (_) {},
      cancelLabel: 'Cancel',
      applyLabel: 'Apply',
      closeSemanticLabel: 'Close filters',
    ),
  ],
);

const _options = [
  SldsFilterDropdownOption(value: 'one', label: 'Option One'),
  SldsFilterDropdownOption(value: 'two', label: 'Option Two'),
  SldsFilterDropdownOption(value: 'three', label: 'Option Three'),
  SldsFilterDropdownOption(value: 'four', label: 'Option Four'),
  SldsFilterDropdownOption(value: 'five', label: 'Option Five'),
];
