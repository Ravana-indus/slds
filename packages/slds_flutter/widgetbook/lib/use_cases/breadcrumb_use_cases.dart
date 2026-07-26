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
      leading: const Icon(Icons.home),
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
