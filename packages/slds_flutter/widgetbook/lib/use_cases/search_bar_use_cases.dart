import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaSearchBar =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=797-8840';

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsSearchBar,
  path: '[Input]/Search Bar',
  designLink: _figmaSearchBar,
)
Widget searchBarInteractiveUseCase(BuildContext context) {
  final state = context.knobs.object.dropdown(
    label: 'Figma state',
    options: SldsSearchBarState.values,
    labelBuilder: (value) => value.name,
  );
  return Center(
    child: SldsSearchBar(
      placeholder: 'Search',
      clearSemanticLabel: 'Clear search',
      visualState: state,
      suggestions: const ['Service details', 'Sri Lanka'],
      onSuggestionSelected: (_) {},
    ),
  );
}
