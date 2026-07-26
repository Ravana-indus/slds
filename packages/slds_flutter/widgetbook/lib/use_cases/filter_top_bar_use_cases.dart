import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Default',
  type: SldsFilterTopBar,
  path: '[Input]/Filter Top Bar',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1164-7122',
)
Widget filterTopBarUseCase(BuildContext context) => SldsFilterTopBar(
  items: [
    SldsFilterTopBarItem(
      label: 'Filter Four',
      selected: true,
      count: 3,
      onPressed: () {},
    ),
    SldsFilterTopBarItem(label: 'Filter One', onPressed: () {}),
    SldsFilterTopBarItem(label: 'Filter Two', onPressed: () {}),
    SldsFilterTopBarItem(label: 'Filter Three', onPressed: () {}),
  ],
  allFiltersLabel: 'All Filters',
  resetLabel: 'Reset',
  onAllFilters: () {},
  onReset: () {},
);
