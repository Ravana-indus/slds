import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaHeader =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=346-3816';

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsHeader,
  path: '[Navigation]/Header',
  designLink: _figmaHeader,
)
Widget headerInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  return Center(
    child: SldsHeader(
      pageTitle: knobs.string(label: 'Page title', initialValue: 'Page Title'),
      state: knobs.object.segmented(
        label: 'Figma state',
        options: SldsHeaderState.values,
        labelBuilder: (value) => value.name,
      ),
      leading: knobs.boolean(label: 'Leading button', initialValue: true),
      trailing: knobs.boolean(label: 'Trailing button', initialValue: true),
      showProgressBar: knobs.boolean(
        label: 'Show progress bar',
        initialValue: true,
      ),
      leadingSemanticLabel: 'Go back',
      trailingSemanticLabel: 'Open navigation',
      progressSemanticValue: '3 of 6 steps complete',
      completedSteps: knobs.int.slider(
        label: 'Completed steps',
        min: 0,
        max: 6,
        initialValue: 3,
      ),
      onLeadingPressed: () {},
      onTrailingPressed: () {},
    ),
  );
}

@widgetbook.UseCase(
  name: 'Figma state matrix',
  type: SldsHeader,
  path: '[Navigation]/Header',
  designLink: _figmaHeader,
)
Widget headerMatrixUseCase(BuildContext context) => Column(
  mainAxisSize: MainAxisSize.min,
  children: [
    SldsHeader(
      pageTitle: 'Page Title',
      leadingSemanticLabel: 'Go back',
      trailingSemanticLabel: 'Open navigation',
      onLeadingPressed: () {},
      onTrailingPressed: () {},
    ),
    const SizedBox(height: 16),
    SldsHeader(
      pageTitle: 'Page Title',
      state: SldsHeaderState.progress,
      leadingSemanticLabel: 'Go back',
      trailingSemanticLabel: 'Open navigation',
      progressSemanticValue: '3 of 6 steps complete',
      onLeadingPressed: () {},
      onTrailingPressed: () {},
    ),
  ],
);
