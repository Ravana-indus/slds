import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaAvatar =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=502-3768';

@widgetbook.UseCase(
  name: 'Figma contract',
  type: SldsAvatar,
  path: '[Display]/Avatar',
  designLink: _figmaAvatar,
)
Widget avatarUseCase(BuildContext context) => Center(
  child: SldsAvatar(
    size: context.knobs.object.dropdown(
      label: 'Size',
      options: SldsAvatarSize.values,
      labelBuilder: (size) => size.name,
    ),
    variant: context.knobs.object.dropdown(
      label: 'Type',
      options: SldsAvatarVariant.values,
      labelBuilder: (variant) => variant.name,
    ),
    initials: context.knobs.string(label: 'Initials', initialValue: 'LK'),
    semanticLabel: context.knobs.string(
      label: 'Accessible name',
      initialValue: 'User profile',
    ),
  ),
);
