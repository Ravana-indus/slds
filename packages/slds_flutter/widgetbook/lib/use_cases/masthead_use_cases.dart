import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Default',
  type: SldsMasthead,
  path: '[Navigation]/Masthead',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1009-31140',
)
Widget mastheadUseCase(BuildContext context) => SldsMasthead(
  identity: const Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.account_balance, color: Colors.white),
      SizedBox(width: 8),
      Text('Official Website', style: TextStyle(color: Colors.white)),
    ],
  ),
  languages: [
    SldsMastheadLanguage(label: 'English', selected: true, onPressed: () {}),
    SldsMastheadLanguage(label: 'සිංහල', onPressed: () {}),
    SldsMastheadLanguage(label: 'தமிழ்', onPressed: () {}),
  ],
);
