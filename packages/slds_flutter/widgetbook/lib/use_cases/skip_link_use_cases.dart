import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Default',
  type: SldsSkipLink,
  path: '[Navigation]/Skip Link',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1237-9375',
)
Widget skipLinkUseCase(BuildContext context) =>
    SldsSkipLink(label: 'Skip to Main Navigation', onPressed: () {});
