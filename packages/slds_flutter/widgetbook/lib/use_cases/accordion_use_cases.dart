import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaAccordion =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=533-3035';

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsAccordion,
  path: '[Display]/Accordion',
  designLink: _figmaAccordion,
)
Widget accordionInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  final visualState = knobs.object.dropdown(
    label: 'Figma visual state',
    options: SldsAccordionVisualState.values,
    labelBuilder: (state) => state.name,
  );
  final disabled = knobs.boolean(label: 'Disabled');
  final locale = knobs.object.dropdown(
    label: 'Language',
    options: const ['English', 'Sinhala', 'Tamil'],
    labelBuilder: (locale) => locale,
  );
  final copy = switch (locale) {
    'Sinhala' => ('අංශයේ නම', 'මෙය විවෘත කළ අංශයේ අන්තර්ගතයයි.'),
    'Tamil' => ('பிரிவின் பெயர்', 'இது விரிவாக்கப்பட்ட பிரிவின் உள்ளடக்கம்.'),
    _ => ('Accordion Name', 'This is the expanded accordion content.'),
  };
  return Center(
    child: SldsAccordion(
      title: copy.$1,
      child: Text(copy.$2),
      expanded: visualState == SldsAccordionVisualState.expanded,
      visualState: visualState,
      focused: knobs.boolean(label: 'Focused'),
      width: knobs.double.slider(
        label: 'Width',
        initialValue: 400,
        min: 280,
        max: 720,
      ),
      onChanged: disabled ? null : (_) {},
    ),
  );
}

@widgetbook.UseCase(
  name: 'Collapsed and expanded source matrix',
  type: SldsAccordion,
  path: '[Display]/Accordion',
  designLink: _figmaAccordion,
)
Widget accordionMatrixUseCase(BuildContext context) => Column(
  mainAxisSize: MainAxisSize.min,
  children: [
    SldsAccordion(
      title: 'Accordion Name',
      child: _sourceContent(),
      visualState: SldsAccordionVisualState.collapsed,
      onChanged: (_) {},
    ),
    const SizedBox(height: 16),
    SldsAccordion(
      title: 'Accordion Name',
      child: _sourceContent(),
      visualState: SldsAccordionVisualState.expanded,
      onChanged: (_) {},
    ),
  ],
);

Widget _sourceContent() => const SizedBox(
  height: 88,
  child: Align(
    alignment: Alignment.topLeft,
    child: Text('This is the expanded accordion content.'),
  ),
);
