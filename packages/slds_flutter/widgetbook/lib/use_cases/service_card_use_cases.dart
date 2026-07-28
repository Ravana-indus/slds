import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Four-state Figma matrix',
  type: SldsServiceCard,
  path: '[Display]/Service Card',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=533-2563',
)
Widget serviceCardMatrixUseCase(BuildContext context) => Padding(
  padding: const EdgeInsets.all(16),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final state in SldsServiceCardVisualState.values) ...[
        SldsServiceCard(
          title: 'Service Name',
          description: 'Enter the description text',
          slot: const Icon(Icons.description_outlined),
          badge: const SldsBadge(label: 'Success', type: SldsBadgeType.success),
          trailing: const Icon(Icons.chevron_right),
          visualState: state,
          onTap: () {},
        ),
        const SizedBox(height: 12),
      ],
    ],
  ),
);
