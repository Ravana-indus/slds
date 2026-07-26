import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaTextArea =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=515-991';

@widgetbook.UseCase(
  name: 'Figma state matrix',
  type: SldsTextArea,
  path: '[Input]/Text Area',
  designLink: _figmaTextArea,
)
Widget textAreaFigmaMatrixUseCase(BuildContext context) => Center(
  child: Wrap(
    spacing: 32,
    runSpacing: 24,
    children: [
      for (final state in SldsTextAreaState.values)
        SldsTextArea(
          label: 'Description',
          required: true,
          placeholder: 'Description placeholder',
          helperText: 'Help Text',
          errorText: 'Error Text',
          visualState: state,
          width: 361,
        ),
    ],
  ),
);

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsTextArea,
  path: '[Input]/Text Area',
  designLink: _figmaTextArea,
)
Widget textAreaInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  final state = knobs.object.dropdown(
    label: 'Figma state',
    options: SldsTextAreaState.values,
    labelBuilder: (value) => value.name,
  );
  return Center(
    child: SldsTextArea(
      label: knobs.string(label: 'Label', initialValue: 'Description'),
      placeholder: 'Description placeholder',
      helperText: 'Help Text',
      errorText: 'Error Text',
      required: knobs.boolean(label: 'Required'),
      showCharacterCount: knobs.boolean(label: 'Show character count'),
      visualState: state,
    ),
  );
}
