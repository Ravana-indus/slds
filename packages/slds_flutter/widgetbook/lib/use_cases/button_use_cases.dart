import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaButton =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=213-1969';

enum _LabelSample {
  englishShort('Continue'),
  englishLong('Continue to secure application'),
  sinhalaShort('ඉදිරියට යන්න'),
  sinhalaLong('ආරක්ෂිත අයදුම්පත වෙත ඉදිරියට යන්න'),
  tamilShort('தொடர்க'),
  tamilLong('பாதுகாப்பான விண்ணப்பத்திற்கு தொடர்க');

  const _LabelSample(this.value);
  final String value;
}

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsButton,
  path: '[Actions]/Button',
  designLink: _figmaButton,
)
Widget buttonInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  final variant = knobs.object.segmented(
    label: 'Variant',
    options: SldsButtonVariant.values,
    labelBuilder: (value) => value.name,
  );
  final size = knobs.object.segmented(
    label: 'Size',
    options: SldsButtonSize.values,
    initialOption: SldsButtonSize.extraLarge,
    labelBuilder: (value) => value.name,
  );
  final state = knobs.object.dropdown(
    label: 'Forced Figma state',
    options: SldsButtonState.values,
    labelBuilder: (value) => value.name,
  );
  final label = knobs.object.dropdown(
    label: 'Label language and length',
    options: _LabelSample.values,
    labelBuilder: (value) => value.name,
  );
  final leading = knobs.boolean(label: 'Leading icon');
  final trailing = knobs.boolean(label: 'Trailing icon');
  final enabled = knobs.boolean(label: 'Enabled', initialValue: true);
  return Center(
    child: SldsButton.label(
      label: label.value,
      onPressed: enabled ? () {} : null,
      variant: variant,
      size: size,
      visualState: state,
      leading: leading
          ? const ExcludeSemantics(
              child: SldsButtonCaretIcon(
                direction: SldsButtonCaretDirection.leading,
              ),
            )
          : null,
      trailing: trailing
          ? const ExcludeSemantics(
              child: SldsButtonCaretIcon(
                direction: SldsButtonCaretDirection.trailing,
              ),
            )
          : null,
    ),
  );
}

@widgetbook.UseCase(
  name: '96-combination Figma matrix',
  type: SldsButton,
  path: '[Actions]/Button',
  designLink: _figmaButton,
)
Widget buttonMatrixUseCase(BuildContext context) => SingleChildScrollView(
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
                SldsButton.label(
                  label: 'Button',
                  onPressed: () {},
                  variant: variant,
                  size: size,
                  visualState: state,
                  leading: const ExcludeSemantics(
                    child: SldsButtonCaretIcon(
                      direction: SldsButtonCaretDirection.leading,
                    ),
                  ),
                  trailing: const ExcludeSemantics(
                    child: SldsButtonCaretIcon(
                      direction: SldsButtonCaretDirection.trailing,
                    ),
                  ),
                ),
              ],
            ),
    ],
  ),
);
