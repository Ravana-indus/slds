import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaActions = 'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG';

Widget _actionIcon(String label, IconData icon) =>
    SldsIconButton(icon: Icon(icon), semanticLabel: label, onPressed: () {});

@widgetbook.UseCase(
  name: '18-variant Figma matrix',
  type: SldsFloatingActionButton,
  path: '[Actions]/Floating Action Button',
  designLink: '$_figmaActions?node-id=248-1851',
)
Widget floatingActionButtonMatrixUseCase(BuildContext context) => Wrap(
  spacing: 16,
  runSpacing: 16,
  children: [
    for (final variant in SldsFloatingActionButtonVariant.values)
      for (final state in SldsButtonState.values)
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('${variant.name} / ${state.name}'),
            const SizedBox(height: 6),
            SldsFloatingActionButton(
              icon: const Icon(Icons.add),
              semanticLabel: 'Add',
              onPressed: () {},
              variant: variant,
              visualState: state,
            ),
          ],
        ),
  ],
);

@widgetbook.UseCase(
  name: 'Types and hover states',
  type: SldsLinkButton,
  path: '[Actions]/Link Button',
  designLink: '$_figmaActions?node-id=248-2291',
)
Widget linkButtonMatrixUseCase(BuildContext context) => Wrap(
  spacing: 24,
  runSpacing: 12,
  children: [
    for (final variant in SldsLinkButtonVariant.values)
      for (final state in SldsLinkButtonState.values)
        SldsLinkButton(
          label: '${variant.name} / ${state.name}',
          onPressed: () {},
          variant: variant,
          visualState: state,
        ),
  ],
);

@widgetbook.UseCase(
  name: 'Text and icon nested slots',
  type: SldsButtonGroup,
  path: '[Actions]/Button Group',
  designLink: '$_figmaActions?node-id=662-3551',
)
Widget buttonGroupUseCase(BuildContext context) => Column(
  mainAxisSize: MainAxisSize.min,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    SldsButtonGroup(
      children: [
        SldsButton.label(label: 'Edit', onPressed: () {}),
        SldsButton.label(label: 'Preview', onPressed: () {}),
      ],
    ),
    const SizedBox(height: 16),
    SldsButtonGroup(
      variant: SldsButtonGroupVariant.icon,
      children: [
        _actionIcon('Edit', Icons.edit_outlined),
        _actionIcon('Share', Icons.share_outlined),
      ],
    ),
  ],
);

@widgetbook.UseCase(
  name: 'Primary and two icon-action slots',
  type: SldsBulkActionBar,
  path: '[Actions]/Bulk Action Bar',
  designLink: '$_figmaActions?node-id=654-3269',
)
Widget bulkActionBarUseCase(BuildContext context) => SldsBulkActionBar(
  leadingIconAction: _actionIcon('Delete', Icons.delete_outline),
  primaryAction: SldsButton.label(label: 'Apply to selected', onPressed: () {}),
  trailingIconAction: _actionIcon('More actions', Icons.more_horiz),
);

@widgetbook.UseCase(
  name: 'Five semantic action slots',
  type: SldsActionMenu,
  path: '[Actions]/Action Menu',
  designLink: '$_figmaActions?node-id=654-3858',
)
Widget actionMenuUseCase(BuildContext context) => SldsActionMenu(
  destructiveAction: SldsLinkButton(
    label: 'Delete',
    variant: SldsLinkButtonVariant.destructive,
    onPressed: () {},
  ),
  editingAction: SldsLinkButton(label: 'Edit', onPressed: () {}),
  stateChangingAction: SldsLinkButton(label: 'Archive', onPressed: () {}),
  navigationAction: SldsLinkButton(label: 'View details', onPressed: () {}),
  workflowAction: SldsLinkButton(label: 'Assign owner', onPressed: () {}),
);
