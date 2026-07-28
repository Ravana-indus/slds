import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaMaskedInput =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=877-3553';

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsMaskedInput,
  path: '[Input]/Input Mask',
  designLink: _figmaMaskedInput,
)
Widget maskedInputInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  final state = knobs.object.dropdown(
    label: 'Figma state',
    options: SldsMaskedInputState.values,
    labelBuilder: (value) => value.name,
  );
  return Center(
    child: SldsMaskedInput(
      label: 'Input',
      leadingMask: knobs.boolean(label: 'Leading mask') ? 'http://' : null,
      trailingMask: knobs.boolean(label: 'Trailing mask') ? '.com' : null,
      placeholder: 'slds',
      helperText: 'Help Text',
      errorText: 'Error Text',
      visualState: state,
    ),
  );
}

@widgetbook.UseCase(
  name: 'Figma state matrix',
  type: SldsMaskedInput,
  path: '[Input]/Input Mask',
  designLink: _figmaMaskedInput,
)
Widget maskedInputFigmaMatrixUseCase(BuildContext context) => Center(
  child: Wrap(
    spacing: 32,
    runSpacing: 24,
    children: [
      for (final state in SldsMaskedInputState.values)
        for (final leadingMask in [false, true])
          for (final trailingMask in [false, true])
            for (final required in [false, true])
              SldsMaskedInput(
                label: 'Input',
                leadingMask: leadingMask ? 'http://' : null,
                trailingMask: trailingMask ? '.com' : null,
                placeholder: 'slds',
                helperText: 'Help Text',
                errorText: 'Error Text',
                required: required,
                visualState: state,
                width: 361,
              ),
    ],
  ),
);
