import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Figma variants',
  type: SldsBanner,
  path: '[Navigation]/Banner',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1025-34665',
)
Widget bannerUseCase(BuildContext context) => Column(
  children: [
    for (final variant in SldsBannerVariant.values)
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: SldsBanner(message: 'System notice content', variant: variant),
      ),
  ],
);
