import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaButtonDock =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=217-10145';

@widgetbook.UseCase(
  name: 'All three slots',
  type: SldsButtonDock,
  path: '[Actions]/Button Dock',
  designLink: _figmaButtonDock,
)
Widget buttonDockUseCase(BuildContext context) => Center(
  child: SldsButtonDock(
    primary: SldsButtonDockAction(label: 'Save changes', onPressed: () {}),
    secondary: SldsButtonDockAction(label: 'Save as draft', onPressed: () {}),
    ghost: SldsButtonDockAction(label: 'Discard', onPressed: () {}),
  ),
);

@widgetbook.UseCase(
  name: 'Optional slots',
  type: SldsButtonDock,
  path: '[Actions]/Button Dock',
  designLink: _figmaButtonDock,
)
Widget buttonDockOptionalSlotsUseCase(BuildContext context) {
  final knobs = context.knobs;
  final showSecondary = knobs.boolean(label: 'Secondary button', initialValue: true);
  final showGhost = knobs.boolean(label: 'Ghost button', initialValue: true);
  final disabled = knobs.boolean(label: 'Disabled');
  return Center(
    child: SldsButtonDock(
      primary: SldsButtonDockAction(
        label: 'Save changes',
        onPressed: disabled ? null : () {},
      ),
      secondary: showSecondary
          ? SldsButtonDockAction(
              label: 'Save as draft',
              onPressed: disabled ? null : () {},
            )
          : null,
      ghost: showGhost
          ? SldsButtonDockAction(
              label: 'Discard',
              onPressed: disabled ? null : () {},
            )
          : null,
    ),
  );
}
