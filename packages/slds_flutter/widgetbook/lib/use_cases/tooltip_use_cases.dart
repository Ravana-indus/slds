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

@widgetbook.UseCase(
  name: 'Three-variant source matrix',
  type: SldsTooltip,
  path: '[Display]/Tooltip',
  designLink: _figmaTooltip,
)
Widget tooltipMatrixUseCase(BuildContext context) => Column(
  mainAxisSize: MainAxisSize.min,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    const SldsTooltip(title: 'Title', variant: SldsTooltipVariant.title),
    const SizedBox(height: 16),
    const SldsTooltip(
      title: 'Tooltip Title',
      description: 'Enter the description text',
      variant: SldsTooltipVariant.titleDescription,
    ),
    const SizedBox(height: 16),
    SldsTooltip(
      title: 'Tooltip Title',
      description: 'Enter the description text',
      detail: '1 of 5',
      actionLabel: 'Action',
      onAction: () {},
      variant: SldsTooltipVariant.action,
    ),
  ],
);
