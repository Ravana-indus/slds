import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaDropdown =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=543-6439';

const _districts = [
  SldsDropdownItem(value: 'batticaloa', label: 'Batticaloa'),
  SldsDropdownItem(value: 'colombo', label: 'Colombo'),
  SldsDropdownItem(value: 'galle', label: 'Galle'),
  SldsDropdownItem(value: 'gampaha', label: 'Gampaha'),
];

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsDropdown,
  path: '[Input]/Dropdown',
  designLink: _figmaDropdown,
)
Widget dropdownInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  final visualState = knobs.object.dropdown(
    label: 'Figma visual state',
    options: SldsDropdownVisualState.values,
    labelBuilder: (state) => state.name,
  );
  final locale = knobs.object.dropdown(
    label: 'Label language',
    options: const ['English', 'Sinhala', 'Tamil'],
    labelBuilder: (value) => value,
  );
  final long = knobs.boolean(label: 'Long label');
  final disabled = knobs.boolean(label: 'Disabled');
  final labels = switch (locale) {
    'Sinhala' =>
      long
          ? ('දිස්ත්‍රික්කය තෝරන්න', 'ඔබගේ පදිංචි දිස්ත්‍රික්කය තෝරන්න')
          : ('දිස්ත්‍රික්කය', 'උදව් පෙළ'),
    'Tamil' =>
      long
          ? (
              'மாவட்டத்தைத் தேர்ந்தெடுக்கவும்',
              'உங்கள் வசிப்பிட மாவட்டத்தைத் தேர்ந்தெடுக்கவும்',
            )
          : ('மாவட்டம்', 'உதவி உரை'),
    _ =>
      long
          ? (
              'Select your residential district',
              'Choose the district where you currently live',
            )
          : ('District', 'Help Text'),
  };
  return Center(
    child: SldsDropdown<String>(
      label: labels.$1,
      items: _districts,
      placeholder: labels.$1,
      searchPlaceholder: 'Search',
      fillingText: 'Col',
      value: visualState == SldsDropdownVisualState.selectedOpen
          ? 'colombo'
          : null,
      onChanged: disabled ? null : (_) {},
      required: knobs.boolean(label: 'Required', initialValue: true),
      helperText: labels.$2,
      visualState: visualState,
      width: knobs.double.slider(
        label: 'Width',
        initialValue: 361,
        min: 280,
        max: 720,
      ),
    ),
  );
}
