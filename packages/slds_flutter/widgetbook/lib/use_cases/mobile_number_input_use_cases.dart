import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaMobileNumber =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=510-3072';

Widget _mobileNumberFlag() => const SizedBox(
  width: 21,
  height: 15,
  child: DecoratedBox(decoration: BoxDecoration(color: Color(0xff0055a4))),
);

Widget _mobileNumberTrailing(SldsMobileNumberInputState state) =>
    switch (state) {
      SldsMobileNumberInputState.filled => const Icon(
        Icons.check_circle,
        size: 20,
      ),
      SldsMobileNumberInputState.error => const Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Icon(Icons.close, size: 20),
          Icon(Icons.error_outline, size: 20),
        ],
      ),
      _ => const Icon(Icons.close, size: 20),
    };

double _mobileNumberTrailingWidth(SldsMobileNumberInputState state) =>
    state == SldsMobileNumberInputState.error ? 72 : 36;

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
      countryFlag: _mobileNumberFlag(),
      countrySemanticLabel: 'Change country calling code',
      onCountryPressed: countrySelector ? () {} : null,
      trailing: trailing
          ? Semantics(
              label: 'Mobile-number status',
              child: _mobileNumberTrailing(state),
            )
          : null,
      trailingWidth: trailing ? _mobileNumberTrailingWidth(state) : null,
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
        for (final required in [false, true])
          SldsMobileNumberInput(
            label: 'Mobile Number',
            placeholder: '77 123 4567',
            helperText: 'Help Text',
            errorText: 'Error Text',
            required: required,
            visualState: state,
            width: 361,
            countryFlag: _mobileNumberFlag(),
            trailing: _mobileNumberTrailing(state),
            trailingWidth: _mobileNumberTrailingWidth(state),
          ),
    ],
  ),
);
