import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaFormField =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=1097-5141';

enum _FormFieldLabelSample {
  englishShort('Mailing Address'),
  englishLong('Primary mailing address for official correspondence'),
  sinhalaShort('තැපැල් ලිපිනය'),
  sinhalaLong('නිල ලිපි හුවමාරුව සඳහා ප්‍රාථමික තැපැල් ලිපිනය'),
  tamilShort('அஞ்சல் முகவரி'),
  tamilLong('அதிகாரப்பூர்வ தொடர்புக்கான முதன்மை அஞ்சல் முகவரி');

  const _FormFieldLabelSample(this.value);
  final String value;
}

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsFormField,
  path: '[Input]/Form Field',
  designLink: _figmaFormField,
)
Widget formFieldInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  final label = knobs.object.dropdown(
    label: 'Legend language and length',
    options: _FormFieldLabelSample.values,
    labelBuilder: (value) => value.name,
  );
  final required = knobs.boolean(label: 'Required');
  final showDescription = knobs.boolean(label: 'Show description');
  final showError = knobs.boolean(label: 'Show group error');
  return Center(
    child: SldsFormField(
      label: label.value,
      width: 600,
      required: required,
      description: showDescription
          ? 'Use an address where we can contact you.'
          : null,
      errorText: showError ? 'Complete every required address field.' : null,
      children: const [
        SldsInput(
          label: 'Street Address',
          placeholder: '123 Main Street',
          width: 536,
        ),
        SldsInput(label: 'City', placeholder: 'Colombo', width: 536),
      ],
    ),
  );
}

@widgetbook.UseCase(
  name: 'Figma reference composition',
  type: SldsFormField,
  path: '[Input]/Form Field',
  designLink: _figmaFormField,
)
Widget formFieldReferenceUseCase(BuildContext context) => Center(
  child: SldsFormField(
    label: 'Mailing Address',
    width: 600,
    children: const [
      SldsInput(
        label: 'Street Address',
        placeholder: '123 Main Street',
        width: 536,
      ),
      SldsInput(label: 'City', placeholder: 'Colombo', width: 536),
    ],
  ),
);
