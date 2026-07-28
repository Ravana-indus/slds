import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaPassword =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=510-2758';

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsPasswordInput,
  path: '[Input]/Password',
  designLink: _figmaPassword,
)
Widget passwordInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  final state = knobs.object.dropdown(
    label: 'Figma state',
    options: SldsPasswordInputState.values,
    labelBuilder: (value) => value.name,
  );
  return Center(
    child: SldsPasswordInput(
      label: 'Password',
      placeholder: 'Example',
      helperText: 'Help Text',
      errorText: 'Error Text',
      visualState: state,
      initiallyVisible: knobs.boolean(label: 'Show password'),
      visibilitySemanticLabel: 'Toggle password visibility',
    ),
  );
}

@widgetbook.UseCase(
  name: 'Figma state matrix',
  type: SldsPasswordInput,
  path: '[Input]/Password',
  designLink: _figmaPassword,
)
Widget passwordFigmaMatrixUseCase(BuildContext context) => Center(
  child: Wrap(
    spacing: 32,
    runSpacing: 24,
    children: [
      for (final state in SldsPasswordInputState.values)
        for (final visible in [false, true])
          for (final required in [false, true])
            SldsPasswordInput(
              label: 'Password',
              placeholder: 'Example',
              helperText: 'Help Text',
              errorText: 'Error Text',
              visualState: state,
              initiallyVisible: visible,
              required: required,
              width: 361,
              visibilitySemanticLabel: 'Toggle password visibility',
            ),
    ],
  ),
);
