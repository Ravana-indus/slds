import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Figma states',
  type: SldsSliderBlock,
  path: '[Input]/Slider Blocks',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1110-1264',
)
Widget sliderBlockUseCase(BuildContext context) => Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    for (final state in SldsSliderBlockState.values)
      Padding(
        padding: const EdgeInsets.all(8),
        child: SldsSliderBlock(
          visualState: state,
          semanticLabel: 'Slider thumb',
          onPressed: () {},
        ),
      ),
  ],
);
