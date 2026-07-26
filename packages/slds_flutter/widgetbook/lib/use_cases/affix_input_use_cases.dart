import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaAffixInput =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=544-2445';

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsAffixInput,
  path: '[Input]/Input with Prefix/Suffix',
  designLink: _figmaAffixInput,
)
Widget affixInputInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  final state = knobs.object.dropdown(
    label: 'Figma state',
    options: SldsAffixInputState.values,
    labelBuilder: (value) => value.name,
  );
  return Center(
    child: SldsAffixInput(
      label: knobs.string(label: 'Label', initialValue: 'Input'),
      prefix: knobs.string(label: 'Prefix', initialValue: 'LKR'),
      suffix: knobs.string(label: 'Suffix', initialValue: 'KG'),
      placeholder: knobs.string(label: 'Placeholder', initialValue: '0000'),
      helperText: 'Help Text',
      errorText: 'Error Text',
      visualState: state,
    ),
  );
}

@widgetbook.UseCase(
  name: 'Figma state matrix',
  type: SldsAffixInput,
  path: '[Input]/Input with Prefix/Suffix',
  designLink: _figmaAffixInput,
)
Widget affixInputFigmaMatrixUseCase(BuildContext context) => Center(
  child: Wrap(
    spacing: 32,
    runSpacing: 24,
    children: [
      for (final state in SldsAffixInputState.values)
        SldsAffixInput(
          label: 'Input',
          prefix: 'LKR',
          suffix: 'KG',
          placeholder: '0000',
          helperText: 'Help Text',
          errorText: 'Error Text',
          visualState: state,
          width: 361,
        ),
    ],
  ),
);
