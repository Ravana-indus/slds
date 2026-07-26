import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Header and cell',
  type: SldsTableBlock,
  path: '[Display]/Table Blocks',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1069-6514',
)
Widget tableBlockUseCase(BuildContext context) => const Padding(
  padding: EdgeInsets.all(16),
  child: SizedBox(
    width: 260,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SldsTableBlock(label: 'Header label', type: SldsTableBlockType.header),
        SldsTableBlock(label: 'Cell label', type: SldsTableBlockType.cell),
      ],
    ),
  ),
);
