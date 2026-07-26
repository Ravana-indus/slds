import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaMobileNumber =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=510-3072';

enum _MobileNumberLabelSample {
  englishShort('Mobile Number'),
  englishLong('Primary contact mobile number'),
  sinhalaShort('ජංගම දුරකථන අංකය'),
  sinhalaLong('ප්‍රධාන සම්බන්ධතා ජංගම දුරකථන අංකය'),
  tamilShort('கையடக்கத் தொலைபேசி எண்'),
  tamilLong('முதன்மை தொடர்பு கையடக்கத் தொலைபேசி எண்');

  const _MobileNumberLabelSample(this.value);
  final String value;
}

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsMobileNumberInput,
  path: '[Input]/Mobile Number',
  designLink: _figmaMobileNumber,
)
Widget mobileNumberInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  final label = knobs.object.dropdown(
    label: 'Label language and length',
    options: _MobileNumberLabelSample.values,
    labelBuilder: (value) => value.name,
  );
  final state = knobs.object.dropdown(
    label: 'Figma state',
    options: SldsMobileNumberInputState.values,
    labelBuilder: (value) => value.name,
  );
  final helper = knobs.boolean(label: 'Show helper text');
  final countrySelector = knobs.boolean(label: 'Country selector enabled');
  final trailing = knobs.boolean(label: 'Trailing icon');
  return Center(
    child: SldsMobileNumberInput(
      label: label.value,
      placeholder: '77 123 4567',
      helperText: helper ? 'Help Text' : null,
      errorText: 'Error Text',
      visualState: state,
      countryFlag: const ExcludeSemantics(child: Icon(Icons.flag_outlined)),
      countrySemanticLabel: 'Change country calling code',
      onCountryPressed: countrySelector ? () {} : null,
      trailing: trailing
          ? Semantics(
              label: 'Mobile-number status',
              child: const Icon(Icons.info),
            )
          : null,
    ),
  );
}

@widgetbook.UseCase(
  name: 'Figma state matrix',
  type: SldsMobileNumberInput,
  path: '[Input]/Mobile Number',
  designLink: _figmaMobileNumber,
)
Widget mobileNumberFigmaMatrixUseCase(BuildContext context) => Center(
  child: Wrap(
    spacing: 32,
    runSpacing: 24,
    children: [
      for (final state in SldsMobileNumberInputState.values)
        SldsMobileNumberInput(
          label: 'Mobile Number',
          placeholder: '77 123 4567',
          helperText: 'Help Text',
          errorText: 'Error Text',
          visualState: state,
          width: 361,
          countryFlag: const ExcludeSemantics(child: Icon(Icons.flag_outlined)),
          trailing: const ExcludeSemantics(child: Icon(Icons.info)),
        ),
    ],
  ),
);
