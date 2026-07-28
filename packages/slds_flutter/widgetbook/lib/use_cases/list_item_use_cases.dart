import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaListItem =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=533-1975';

@widgetbook.UseCase(
  name: 'Four-state Figma matrix',
  type: SldsListItem,
  path: '[Display]/List Item',
  designLink: _figmaListItem,
)
Widget listItemMatrixUseCase(BuildContext context) => Padding(
  padding: const EdgeInsets.all(16),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final state in SldsListItemVisualState.values) ...[
        SldsListItem(
          title: 'List Name',
          description: 'Enter the description text',
          leading: const Icon(Icons.business_center_outlined),
          badge: const SldsBadge(label: 'New', type: SldsBadgeType.success),
          trailing: const Icon(Icons.chevron_right),
          visualState: state,
          onTap: () {},
        ),
        const SizedBox(height: 12),
      ],
    ],
  ),
);
