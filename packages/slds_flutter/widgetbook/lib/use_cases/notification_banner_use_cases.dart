import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Feedback variants',
  type: SldsNotificationBanner,
  path: '[Feedback]/Notification Banner',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=459-3243',
)
Widget notificationBannerUseCase(BuildContext context) => Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final variant in SldsNotificationBannerVariant.values) ...[
            SldsNotificationBanner(
              message: '${variant.name} message',
              variant: variant,
              actionLabel: 'View details',
              onAction: () {},
              dismissTooltip: 'Dismiss notification',
              onDismiss: () {},
            ),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
