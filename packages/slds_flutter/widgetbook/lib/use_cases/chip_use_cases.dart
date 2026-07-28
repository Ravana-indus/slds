import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaChips =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=512-1015';

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsChip,
  path: '[Display]/Chips',
  designLink: _figmaChips,
)
Widget chipInteractiveUseCase(BuildContext context) => Center(
  child: SldsChip(
    label: context.knobs.string(label: 'Label', initialValue: 'Label'),
    variant: context.knobs.object.dropdown(
      label: 'Figma variant',
      options: SldsChipVariant.values,
      labelBuilder: (value) => value.name,
    ),
    compact: context.knobs.boolean(label: 'Compact'),
    onDeleted: () {},
  ),
);

@widgetbook.UseCase(
  name: 'Four-variant Figma matrix',
  type: SldsChip,
  path: '[Display]/Chips',
  designLink: _figmaChips,
)
Widget chipMatrixUseCase(BuildContext context) => Center(
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final compact in [false, true])
        for (final variant in SldsChipVariant.values) ...[
          SldsChip(
            label: 'Label',
            variant: variant,
            compact: compact,
            onDeleted: () {},
          ),
          const SizedBox(height: 16),
        ],
    ],
  ),
);
