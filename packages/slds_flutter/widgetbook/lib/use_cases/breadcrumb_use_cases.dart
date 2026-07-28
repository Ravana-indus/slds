import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Figma states',
  type: SldsBreadcrumbs,
  path: '[Navigation]/Breadcrumbs',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=956-3723',
)
Widget breadcrumbUseCase(BuildContext context) => SldsBreadcrumbs(
  items: [
    SldsBreadcrumbItem(
      label: 'Home',
      leading: const Icon(Icons.home_outlined),
      onPressed: () {},
    ),
    const SldsBreadcrumbItem(
      label: 'Services',
      state: SldsBreadcrumbState.disabled,
    ),
    const SldsBreadcrumbItem(
      label: 'Current page',
      state: SldsBreadcrumbState.current,
    ),
  ],
);

@widgetbook.UseCase(
  name: 'State and icon-slot matrix',
  type: SldsBreadcrumbs,
  path: '[Navigation]/Breadcrumbs',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=956-3723',
)
Widget breadcrumbMatrixUseCase(BuildContext context) => Wrap(
  spacing: 24,
  runSpacing: 16,
  children: [
    for (final state in SldsBreadcrumbState.values)
      SldsBreadcrumbs(
        items: [
          SldsBreadcrumbItem(
            label: state.name,
            state: state,
            leading: const Icon(Icons.home_outlined, size: 72),
            trailing: const Icon(Icons.chevron_right, size: 72),
            onPressed: state == SldsBreadcrumbState.defaultState ? () {} : null,
          ),
        ],
      ),
    const SldsBreadcrumbs(
      items: [SldsBreadcrumbItem(label: 'No leading or trailing icon')],
    ),
  ],
);
