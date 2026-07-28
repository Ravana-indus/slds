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
      initialValue: state == SldsSearchBarState.filled ? 'Service' : '',
      clearSemanticLabel: 'Clear search',
      visualState: state,
      device: context.knobs.object.dropdown(
        label: 'Figma device',
        options: SldsSearchBarDevice.values,
        labelBuilder: (value) => value.name,
      ),
      suggestions: const ['Service details', 'Sri Lanka'],
      onSuggestionSelected: (_) {},
    ),
  );
}

@widgetbook.UseCase(
  name: 'Figma web and mobile state matrix',
  type: SldsSearchBar,
  path: '[Input]/Search Bar',
  designLink: _figmaSearchBar,
)
Widget searchBarMatrixUseCase(BuildContext context) => SingleChildScrollView(
  padding: const EdgeInsets.all(24),
  child: Wrap(
    spacing: 24,
    runSpacing: 24,
    children: [
      for (final device in SldsSearchBarDevice.values)
        for (final state in SldsSearchBarState.values)
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('${device.name} / ${state.name}'),
              const SizedBox(height: 8),
              SldsSearchBar(
                placeholder: 'Search',
                initialValue: state == SldsSearchBarState.filled
                    ? 'Service'
                    : '',
                clearSemanticLabel: 'Clear search',
                visualState: state,
                device: device,
                suggestions: const ['Service details', 'Sri Lanka'],
                onSuggestionSelected: (_) {},
              ),
            ],
          ),
    ],
  ),
);
