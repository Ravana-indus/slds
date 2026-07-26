import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaDivider =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=502-3758';

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsDivider,
  path: '[Display]/Divider',
  designLink: _figmaDivider,
)
Widget dividerInteractiveUseCase(BuildContext context) => Padding(
  padding: const EdgeInsets.all(16),
  child: SldsDivider(
    variant: context.knobs.object.dropdown(
      label: 'Figma variant',
      options: SldsDividerVariant.values,
      labelBuilder: (value) => value.name,
    ),
    label: context.knobs.string(label: 'Button label', initialValue: 'Button'),
    onPressed: () {},
  ),
);
