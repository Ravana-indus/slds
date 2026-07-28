import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaIconButton =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=217-9203';

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsIconButton,
  path: '[Actions]/Icon Button',
  designLink: _figmaIconButton,
)
Widget iconButtonInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  final variant = knobs.object.segmented(
    label: 'Variant',
    options: SldsButtonVariant.values,
    labelBuilder: (value) => value.name,
  );
  final size = knobs.object.segmented(
    label: 'Size',
    options: SldsButtonSize.values,
    labelBuilder: (value) => value.name,
  );
  final state = knobs.object.dropdown(
    label: 'Forced Figma state',
    options: SldsButtonState.values,
    labelBuilder: (value) => value.name,
  );
  final enabled = knobs.boolean(label: 'Enabled', initialValue: true);
  return Center(
    child: SldsIconButton(
      icon: const ExcludeSemantics(child: SldsIconButtonPlusIcon()),
      semanticLabel: 'Add item',
      onPressed: enabled ? () {} : null,
      variant: variant,
      size: size,
      visualState: state,
    ),
  );
}

@widgetbook.UseCase(
  name: '96-combination Figma matrix',
  type: SldsIconButton,
  path: '[Actions]/Icon Button',
  designLink: _figmaIconButton,
)
Widget iconButtonMatrixUseCase(BuildContext context) => SingleChildScrollView(
  padding: const EdgeInsets.all(24),
  child: Wrap(
    spacing: 16,
    runSpacing: 16,
    children: [
      for (final variant in SldsButtonVariant.values)
        for (final size in SldsButtonSize.values)
          for (final state in SldsButtonState.values)
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('${variant.name} / ${size.name} / ${state.name}'),
                const SizedBox(height: 6),
                SldsIconButton(
                  icon: const ExcludeSemantics(child: SldsIconButtonPlusIcon()),
                  semanticLabel: 'Add item',
                  onPressed: () {},
                  variant: variant,
                  size: size,
                  visualState: state,
                ),
              ],
            ),
    ],
  ),
);
