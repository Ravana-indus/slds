import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaTooltip =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=502-4336';

@widgetbook.UseCase(
  name: 'Figma contract',
  type: SldsTooltip,
  path: '[Display]/Tooltip',
  designLink: _figmaTooltip,
)
Widget tooltipUseCase(BuildContext context) {
  final variant = context.knobs.object.dropdown(
    label: 'Figma variant',
    options: SldsTooltipVariant.values,
    labelBuilder: (variant) => variant.name,
  );
  final interactive = context.knobs.boolean(label: 'Interactive trigger');
  return Center(
    child: SldsTooltip(
      title: context.knobs.string(
        label: 'Title',
        initialValue: 'Tooltip Title',
      ),
      description: context.knobs.string(
        label: 'Description',
        initialValue: 'Enter the description text',
      ),
      detail: '1 of 5',
      actionLabel: 'Action',
      onAction: () {},
      variant: variant,
      trigger: interactive
          ? SldsButton.label(label: 'Show tooltip', onPressed: () {})
          : null,
    ),
  );
}
