import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaTextInput =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=391-2787';

enum _InputLabelSample {
  englishShort('Email'),
  englishLong('Official correspondence email address'),
  sinhalaShort('විද්‍යුත් තැපෑල'),
  sinhalaLong('නිල ලිපි හුවමාරුව සඳහා විද්‍යුත් තැපැල් ලිපිනය'),
  tamilShort('மின்னஞ்சல்'),
  tamilLong('அதிகாரப்பூர்வ தொடர்புக்கான முதன்மை மின்னஞ்சல் முகவரி');

  const _InputLabelSample(this.value);
  final String value;
}

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsInput,
  path: '[Input]/Text Input',
  designLink: _figmaTextInput,
)
Widget inputInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  final label = knobs.object.dropdown(
    label: 'Label language and length',
    options: _InputLabelSample.values,
    labelBuilder: (value) => value.name,
  );
  final state = knobs.object.dropdown(
    label: 'Figma state',
    options: SldsInputState.values,
    labelBuilder: (value) => value.name,
  );
  final leading = knobs.boolean(label: 'Leading icon');
  final trailing = knobs.boolean(label: 'Trailing icon');
  final showInfoButton = knobs.boolean(label: 'Show info button');
  final required = knobs.boolean(label: 'Required');
  final helper = knobs.boolean(label: 'Show helper text');
  final size = knobs.object.dropdown(
    label: 'Size',
    options: SldsInputSize.values,
    labelBuilder: (value) => value.name,
  );
  return Center(
    child: SldsInput(
      label: label.value,
      placeholder: 'info@example.com',
      helperText: helper ? 'Help Text' : null,
      errorText: 'Error Text',
      required: required,
      size: size,
      visualState: state,
      leading: leading
          ? Semantics(label: 'Account', child: const Icon(Icons.star_border))
          : null,
      trailing: trailing
          ? Semantics(label: 'More information', child: const Icon(Icons.info))
          : null,
      showInfoButton: showInfoButton,
      onInfoPressed: showInfoButton ? () {} : null,
    ),
  );
}

@widgetbook.UseCase(
  name: 'Figma state matrix',
  type: SldsInput,
  path: '[Input]/Text Input',
  designLink: _figmaTextInput,
)
Widget inputFigmaMatrixUseCase(BuildContext context) => Center(
  child: Wrap(
    spacing: 32,
    runSpacing: 24,
    children: [
      for (final state in SldsInputState.values)
        SldsInput(
          label: 'Email',
          placeholder: 'info@example.com',
          helperText: 'Help Text',
          errorText: 'Error Text',
          required: true,
          visualState: state,
          width: 361,
          leading: const ExcludeSemantics(child: Icon(Icons.star_border)),
          trailing: const ExcludeSemantics(child: Icon(Icons.star_border)),
          showInfoButton: true,
          onInfoPressed: () {},
        ),
    ],
  ),
);

@widgetbook.UseCase(
  name: 'Compact size (mobile density)',
  type: SldsInput,
  path: '[Input]/Text Input',
  designLink: _figmaTextInput,
)
Widget inputCompactMatrixUseCase(BuildContext context) => Center(
  child: Wrap(
    spacing: 32,
    runSpacing: 24,
    children: [
      for (final state in SldsInputState.values)
        SldsInput(
          label: 'Email',
          placeholder: 'info@example.com',
          helperText: 'Help Text',
          errorText: 'Error Text',
          required: true,
          visualState: state,
          size: SldsInputSize.compact,
          width: 361,
          leading: const ExcludeSemantics(child: Icon(Icons.star_border)),
          trailing: const ExcludeSemantics(child: Icon(Icons.star_border)),
          showInfoButton: true,
          onInfoPressed: () {},
        ),
    ],
  ),
);
