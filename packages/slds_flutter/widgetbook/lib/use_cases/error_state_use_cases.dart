import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Error types',
  type: SldsErrorState,
  path: '[Feedback]/Error State',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=408-3103',
)
Widget errorStateUseCase(BuildContext context) => Column(
  mainAxisSize: MainAxisSize.min,
  children: [
    for (final type in SldsErrorStateType.values) ...[
      SldsErrorState(
        type: type,
        illustration: Icon(switch (type) {
          SldsErrorStateType.maintenance => Icons.construction_outlined,
          SldsErrorStateType.pageNotFound => Icons.find_in_page_outlined,
          SldsErrorStateType.pageNotWorking => Icons.cloud_off_outlined,
          SldsErrorStateType.unauthorized => Icons.lock_outline,
        }, size: 120),
        title: _copy(type).$1,
        description: _copy(type).$2,
        action: type == SldsErrorStateType.maintenance
            ? null
            : SldsButton.label(
                label: 'Go to Home',
                variant: SldsButtonVariant.secondary,
                size: SldsButtonSize.large,
                onPressed: () {},
              ),
      ),
      const SizedBox(height: 32),
    ],
  ],
);

(String, String) _copy(SldsErrorStateType type) => switch (type) {
  SldsErrorStateType.maintenance => (
    'System is down for Maintenance',
    "We promise, we'll be right back!",
  ),
  SldsErrorStateType.pageNotFound => (
    'Page not found',
    'Sorry we were unable to find that page',
  ),
  SldsErrorStateType.pageNotWorking => (
    'This page isn’t working',
    'We apologise and are fixing the problem. Please try again later.',
  ),
  SldsErrorStateType.unauthorized => (
    'Unauthorized',
    'Something has gone wrong on the app’s server',
  ),
};
