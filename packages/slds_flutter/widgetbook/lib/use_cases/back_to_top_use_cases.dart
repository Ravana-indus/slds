import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Figma states',
  type: SldsBackToTop,
  path: '[Navigation]/Back to Top',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1002-7338',
)
Widget backToTopUseCase(BuildContext context) => Wrap(
  spacing: 16,
  children: [
    for (final state in SldsBackToTopState.values)
      SldsBackToTop(
        semanticLabel: 'Back to top ${state.name}',
        onPressed: () {},
        state: state,
      ),
  ],
);
