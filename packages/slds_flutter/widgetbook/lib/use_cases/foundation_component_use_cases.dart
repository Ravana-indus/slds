import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figma = 'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG';

Widget _action(String label) => SldsButton(
  size: SldsButtonSize.small,
  onPressed: () {},
  child: Text(label),
);

@widgetbook.UseCase(
  name: 'Nested actions',
  type: SldsAlertDialog,
  path: '[Feedback]/Alert Dialog',
  designLink: '$_figma?node-id=430-4660',
)
Widget alertDialogUseCase(BuildContext context) => Center(
  child: SldsAlertDialog(
    title: 'Alert Title',
    message:
        'Here is a sample alert dialog showcasing interactive buttons for user actions.',
    declineAction: SldsButton.label(
      label: 'Decline',
      variant: SldsButtonVariant.secondary,
      onPressed: () {},
    ),
    confirmAction: SldsButton.label(label: 'Confrim', onPressed: () {}),
  ),
);

@widgetbook.UseCase(
  name: 'Variants and slots',
  type: SldsCard,
  path: '[Display]/Card',
  designLink: '$_figma?node-id=62-10',
)
Widget cardUseCase(BuildContext context) => Wrap(
  spacing: 16,
  runSpacing: 16,
  children: [
    for (final variant in SldsCardVariant.values)
      SldsCard(
        variant: variant,
        width: 280,
        image: const ColoredBox(
          color: Color(0xFFFFC700),
          child: SizedBox.expand(),
        ),
        actions: _action('Continue'),
        child: const Text('Card body with an image and action slot.'),
      ),
  ],
);

@widgetbook.UseCase(
  name: 'All responsive layouts',
  type: SldsFooter,
  path: '[Navigation]/Footer',
  designLink: '$_figma?node-id=1052-36390',
)
Widget footerUseCase(BuildContext context) => Column(
  children: [
    for (final type in SldsFooterType.values) ...[
      SldsFooter(
        type: type,
        logo: const Icon(Icons.account_balance, size: 32),
        title: 'Sri Lanka Design System',
        description: 'Services built for everyone.',
        copyright: '© Government of Sri Lanka',
        socialActions: const [Icon(Icons.language), Icon(Icons.mail_outline)],
        groups: const [
          SldsFooterGroup(
            title: 'Services',
            links: [Text('Find a service'), Text('Contact us')],
          ),
          SldsFooterGroup(title: 'Help', links: [Text('Accessibility')]),
        ],
      ),
      const SizedBox(height: 24),
    ],
  ],
);

@widgetbook.UseCase(
  name: 'Figma state and content matrix',
  type: SldsIconCard,
  path: '[Display]/Icon Card',
  designLink: '$_figma?node-id=533-2742',
)
Widget iconCardUseCase(BuildContext context) => Wrap(
  spacing: 16,
  runSpacing: 16,
  children: [
    for (final variant in SldsIconCardVariant.values)
      SldsIconCard(
        title: variant.name,
        description: 'Description',
        icon: const Icon(Icons.account_tree_outlined),
        variant: variant,
        isNew: true,
        onTap: () {},
      ),
  ],
);

@widgetbook.UseCase(
  name: 'All levels and states',
  type: SldsInPageNavigation,
  path: '[Navigation]/In-page Navigation',
  designLink: '$_figma?node-id=1342-7368',
)
Widget inPageNavigationUseCase(BuildContext context) => Column(
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    for (final level in SldsInPageNavigationLevel.values) ...[
      Text('Level ${level.index + 1}'),
      for (final state in SldsInPageNavigationState.values)
        SldsInPageNavigation(
          label: '${level.name} — ${state.name}',
          number: level == SldsInPageNavigationLevel.four ? null : '2.1',
          level: level,
          state: state,
          trailing: level == SldsInPageNavigationLevel.four
              ? const Icon(Icons.chevron_right)
              : null,
          onPressed: state == SldsInPageNavigationState.disabled ? null : () {},
        ),
      const SizedBox(height: 16),
    ],
  ],
);

@widgetbook.UseCase(
  name: 'Status variants with leading slot',
  type: SldsInset,
  path: '[Display]/Inset',
  designLink: '$_figma?node-id=1074-7029',
)
Widget insetUseCase(BuildContext context) => Column(
  children: [
    for (final variant in SldsInsetVariant.values) ...[
      SldsInset(
        variant: variant,
        leading: const Icon(Icons.info_outline),
        child: Text('${variant.name} information'),
      ),
      const SizedBox(height: 12),
    ],
  ],
);

@widgetbook.UseCase(
  name: 'Selected and footer slots',
  type: SldsNavigationDrawer,
  path: '[Navigation]/Navigation Drawer',
  designLink: '$_figma?node-id=959-4570',
)
Widget navigationDrawerUseCase(BuildContext context) => SizedBox(
  height: 480,
  child: SldsNavigationDrawer(
    title: 'Navigation',
    footer: const Text('Version 0.1'),
    items: [
      SldsNavigationDrawerItem(
        label: 'Overview',
        icon: Icons.home_outlined,
        selected: true,
        onTap: () {},
      ),
      SldsNavigationDrawerItem(
        label: 'Services',
        description: 'Browse available services',
        icon: Icons.apps_outlined,
        onTap: () {},
      ),
    ],
  ),
);

@widgetbook.UseCase(
  name: 'All process states',
  type: SldsProcessList,
  path: '[Display]/Process List',
  designLink: '$_figma?node-id=533-3256',
)
Widget processListUseCase(BuildContext context) => SldsProcessList(
  steps: [
    for (final status in SldsProcessStatus.values)
      SldsProcessStep(
        title: status.name,
        description: 'Step description',
        status: status,
      ),
  ],
);

@widgetbook.UseCase(
  name: 'All states and child slot',
  type: SldsSlot,
  path: '[Display]/Slot',
  designLink: '$_figma?node-id=533-3229',
)
Widget slotUseCase(BuildContext context) => Wrap(
  spacing: 12,
  children: [
    for (final state in SldsSlotState.values)
      SldsSlot(state: state, child: Text(state.name.substring(0, 1))),
  ],
);

@widgetbook.UseCase(
  name: 'State and action-slot matrix',
  type: SldsSnackbar,
  path: '[Feedback]/Snackbar',
  designLink: '$_figma?node-id=408-3047',
)
Widget snackbarUseCase(BuildContext context) => Column(
  mainAxisSize: MainAxisSize.min,
  children: [
    for (final state in [
      SldsComponentState.defaultState,
      SldsComponentState.focus,
      SldsComponentState.error,
      SldsComponentState.success,
      SldsComponentState.disabled,
    ]) ...[
      SldsSnackbar(
        title: state.name,
        description: 'Supporting message',
        actionLabel: 'Undo',
        onAction: state == SldsComponentState.disabled ? null : () {},
        state: state,
      ),
      const SizedBox(height: 12),
    ],
  ],
);

@widgetbook.UseCase(
  name: 'Source default and empty action slot',
  type: SldsSnackbar,
  path: '[Feedback]/Snackbar',
  designLink: '$_figma?node-id=408-3047',
)
Widget snackbarSourceAndEmptyActionUseCase(BuildContext context) => Column(
  mainAxisSize: MainAxisSize.min,
  children: [
    SldsSnackbar(
      title: 'Title Text',
      description: 'Enter the description text',
      actionLabel: 'Button',
      onAction: () {},
    ),
    const SizedBox(height: 16),
    const SldsSnackbar(
      title: 'Title Text',
      description: 'The optional action slot is empty.',
    ),
  ],
);

@widgetbook.UseCase(
  name: 'Progress matrix',
  type: SldsStepIndicator,
  path: '[Feedback]/Step Indicator',
  designLink: '$_figma?node-id=502-2651',
)
Widget stepIndicatorUseCase(BuildContext context) => Column(
  children: [
    for (final active in [0, 1, 2, 4])
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: SldsStepIndicator(steps: 4, activeSteps: active),
      ),
  ],
);

@widgetbook.UseCase(
  name: 'Value and trailing-slot examples',
  type: SldsSummaryList,
  path: '[Display]/Summary List',
  designLink: '$_figma?node-id=533-3130',
)
Widget summaryListUseCase(BuildContext context) => const SldsSummaryList(
  items: [
    SldsSummaryItem(label: 'Reference', value: 'SLDS-001'),
    SldsSummaryItem(
      label: 'Status',
      trailing: SldsBadge(label: 'Approved', type: SldsBadgeType.approved),
    ),
  ],
);

@widgetbook.UseCase(
  name: 'Nested item matrix',
  type: SldsTabBar,
  path: '[Navigation]/Tabs',
  designLink: '$_figma?node-id=346-487',
)
Widget tabsUseCase(BuildContext context) => SldsTabBar(
  selectedIndex: 1,
  onChanged: (_) {},
  items: const [
    SldsTabItem(label: 'Overview', leading: Icon(Icons.home_outlined)),
    SldsTabItem(label: 'Messages', badgeCount: 3),
    SldsTabItem(label: 'Settings', trailing: Icon(Icons.tune)),
  ],
);

@widgetbook.UseCase(
  name: 'Semantic and interaction matrix',
  type: SldsTag,
  path: '[Feedback]/Tag',
  designLink: '$_figma?node-id=1417-6926',
)
Widget tagUseCase(BuildContext context) => Wrap(
  spacing: 8,
  runSpacing: 8,
  children: [
    for (final variant in SldsTagVariant.values)
      SldsTag(label: variant.name, variant: variant),
  ],
);
