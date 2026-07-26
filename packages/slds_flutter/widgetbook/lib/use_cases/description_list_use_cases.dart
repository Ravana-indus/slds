import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Default',
  type: SldsDescriptionList,
  path: '[Display]/Description List',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1237-9376',
)
Widget descriptionListUseCase(BuildContext context) => const Padding(
      padding: EdgeInsets.all(16),
      child: SldsDescriptionList(
        title: 'User Account Metadata',
        semanticLabel: 'User account metadata',
        items: [
          SldsDescriptionListItem(term: 'Full name', detail: 'Jhon Doe'),
          SldsDescriptionListItem(
            term: 'Account Status',
            detail: 'Active',
          ),
          SldsDescriptionListItem(
            term: 'Last login',
            detail: '2 hours ago',
          ),
        ],
      ),
    );
