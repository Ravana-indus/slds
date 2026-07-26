import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Default',
  type: SldsFeedbackWidget,
  path: '[Input]/Feedback Widget',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1117-1619',
)
Widget feedbackWidgetUseCase(BuildContext context) => SldsFeedbackWidget(
  question: 'Was this page helpful?',
  positiveLabel: 'Yes',
  negativeLabel: 'No',
  onPositive: () {},
  onNegative: () {},
);
