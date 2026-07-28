import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Header and cell',
  type: SldsTableBlock,
  path: '[Display]/Table Blocks',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1069-6514',
)
Widget tableBlockUseCase(BuildContext context) {
  final control = context.knobs.object.dropdown(
    label: 'Data control',
    options: SldsTableBlockControl.values,
    labelBuilder: (value) => value.name,
  );
  final direction = context.knobs.object.dropdown(
    label: 'Sort direction',
    options: SldsTableSortDirection.values,
    labelBuilder: (value) => value.name,
  );
  final enabled = context.knobs.boolean(
    label: 'Controls enabled',
    initialValue: true,
  );
  return Padding(
    padding: const EdgeInsets.all(16),
    child: SizedBox(
      width: 260,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SldsTableBlock(
            label: 'Header label',
            type: SldsTableBlockType.header,
            control: control,
            sortDirection: direction,
            enabled: enabled,
          ),
          const SldsTableBlock(
            label: 'Cell label',
            type: SldsTableBlockType.cell,
          ),
        ],
      ),
    ),
  );
}
