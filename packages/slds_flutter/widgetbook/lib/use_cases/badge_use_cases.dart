import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaBadge =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=459-1448';

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsBadge,
  path: '[Feedback]/Badge',
  designLink: _figmaBadge,
)
Widget badgeInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  return Center(
    child: SldsBadge(
      label: knobs.string(label: 'Label', initialValue: 'Success'),
      type: knobs.object.dropdown(
        label: 'Type',
        options: SldsBadgeType.values,
        labelBuilder: (value) => value.name,
      ),
    ),
  );
}

@widgetbook.UseCase(
  name: '13-type Figma matrix',
  type: SldsBadge,
  path: '[Feedback]/Badge',
  designLink: _figmaBadge,
)
Widget badgeMatrixUseCase(BuildContext context) => Center(
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final type in SldsBadgeType.values) ...[
        SldsBadge(label: _labelFor(type), type: type),
        const SizedBox(height: 16),
      ],
    ],
  ),
);

String _labelFor(SldsBadgeType type) => switch (type) {
  SldsBadgeType.success => 'Success',
  SldsBadgeType.pending => 'Pending',
  SldsBadgeType.error => 'Error',
  SldsBadgeType.info => 'Info',
  SldsBadgeType.neutral => 'Neutral',
  SldsBadgeType.draft => 'Draft',
  SldsBadgeType.submitted => 'Submitted',
  SldsBadgeType.inReview => 'In Review',
  SldsBadgeType.approved => 'Approved',
  SldsBadgeType.rejected => 'Rejected',
  SldsBadgeType.escalated => 'Escalated',
  SldsBadgeType.onHold => 'On Hold',
  SldsBadgeType.archived => 'Archived',
};
