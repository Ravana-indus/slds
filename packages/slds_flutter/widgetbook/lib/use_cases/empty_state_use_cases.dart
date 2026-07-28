import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Document empty state',
  type: SldsEmptyState,
  path: '[Feedback]/Empty State',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=346-5196',
)
Widget emptyStateUseCase(BuildContext context) => SldsEmptyState(
  illustration: const Icon(Icons.create_new_folder_outlined, size: 120),
  title: 'No documents added yet',
  description: 'Your uploaded documents will appear here once added.',
  action: SldsButton.label(
    label: 'Add Document',
    size: SldsButtonSize.large,
    onPressed: () {},
  ),
);
