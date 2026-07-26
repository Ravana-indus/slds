import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaToggle =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=543-6036';

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsToggle,
  path: '[Input]/Toggle',
  designLink: _figmaToggle,
)
Widget toggleInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  final disabled = knobs.boolean(label: 'Disabled');
  return Center(
    child: SldsToggle(
      value: knobs.boolean(label: 'Checked'),
      focused: knobs.boolean(label: 'Focused'),
      onChanged: disabled ? null : (_) {},
      semanticLabel: knobs.string(
        label: 'Accessible name',
        initialValue: 'Status alerts',
      ),
    ),
  );
}

@widgetbook.UseCase(
  name: 'Figma state matrix',
  type: SldsToggle,
  path: '[Input]/Toggle',
  designLink: _figmaToggle,
)
Widget toggleMatrixUseCase(BuildContext context) => Center(
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final configuration in _configurations) ...[
        SldsToggle(
          value: configuration.checked,
          focused: configuration.focused,
          onChanged: configuration.disabled ? null : (_) {},
          semanticLabel: configuration.name,
        ),
        const SizedBox(height: 19),
      ],
    ],
  ),
);

const _configurations = [
  _ToggleConfiguration('Default'),
  _ToggleConfiguration('Default – Focus', focused: true),
  _ToggleConfiguration('Checked', checked: true),
  _ToggleConfiguration('Checked – Focus', checked: true, focused: true),
  _ToggleConfiguration('Disable – Default', disabled: true),
  _ToggleConfiguration('Disable – Checked', checked: true, disabled: true),
];

class _ToggleConfiguration {
  const _ToggleConfiguration(
    this.name, {
    this.checked = false,
    this.focused = false,
    this.disabled = false,
  });

  final String name;
  final bool checked;
  final bool focused;
  final bool disabled;
}
