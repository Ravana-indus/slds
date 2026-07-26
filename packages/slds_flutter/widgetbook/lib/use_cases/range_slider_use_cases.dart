import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Figma values',
  type: SldsRangeSlider,
  path: '[Input]/Range Slider',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1112-1635',
)
Widget rangeSliderUseCase(BuildContext context) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SldsRangeSlider(value: 0, onChanged: (_) {}),
        const SizedBox(height: 16),
        SldsRangeSlider(value: .5, onChanged: (_) {}),
        const SizedBox(height: 16),
        const SldsRangeSlider(value: 0, enabled: false, onChanged: null),
      ],
    );
