import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Default',
  type: SldsFlyout,
  path: '[Navigation]/Flyout',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1017-32937',
)
Widget flyoutDefaultUseCase(BuildContext context) => SldsFlyout(
  type: SldsFlyoutType.defaultState,
  background: _background(),
  sections: [
    SldsFlyoutSection(
      title: 'Powerful and simple services',
      items: [
        SldsFlyoutItem(
          title: 'Service application',
          description: 'Start your application',
          icon: const Icon(Icons.description_outlined),
          onPressed: () {},
        ),
        SldsFlyoutItem(
          title: 'Track request',
          description: 'Check an application status',
          icon: const Icon(Icons.track_changes_outlined),
          onPressed: () {},
        ),
      ],
    ),
    SldsFlyoutSection(
      items: [
        SldsFlyoutItem(
          title: 'Support',
          description: 'Find help and contact details',
          icon: const Icon(Icons.help_outline),
          onPressed: () {},
        ),
      ],
    ),
  ],
);

@widgetbook.UseCase(
  name: 'Single',
  type: SldsFlyout,
  path: '[Navigation]/Flyout',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1017-32937',
)
Widget flyoutSingleUseCase(BuildContext context) => SldsFlyout(
  type: SldsFlyoutType.single,
  background: _background(),
  sections: [
    SldsFlyoutSection(
      items: [
        SldsFlyoutItem(
          title: 'Service application',
          description: 'Start your application',
          icon: const Icon(Icons.description_outlined),
          onPressed: () {},
        ),
        SldsFlyoutItem(
          title: 'Track request',
          description: 'Check an application status',
          icon: const Icon(Icons.track_changes_outlined),
          onPressed: () {},
        ),
      ],
    ),
  ],
);

@widgetbook.UseCase(
  name: 'Double',
  type: SldsFlyout,
  path: '[Navigation]/Flyout',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1017-32937',
)
Widget flyoutDoubleUseCase(BuildContext context) => SldsFlyout(
  type: SldsFlyoutType.double,
  background: _background(),
  sections: [_serviceSection(), _supportSection()],
);

@widgetbook.UseCase(
  name: 'Basic',
  type: SldsFlyout,
  path: '[Navigation]/Flyout',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1017-32937',
)
Widget flyoutBasicUseCase(BuildContext context) => SldsFlyout(
  type: SldsFlyoutType.basic,
  background: _background(),
  sections: [_serviceSection(), _supportSection()],
);

Widget _background() => Builder(
  builder: (context) => ColoredBox(color: context.slds.colors.surfaceHover),
);

SldsFlyoutSection _serviceSection() => SldsFlyoutSection(
  title: 'Services',
  items: [
    SldsFlyoutItem(
      title: 'Service application',
      description: 'Start your application',
      icon: const Icon(Icons.description_outlined),
      onPressed: () {},
    ),
  ],
);

SldsFlyoutSection _supportSection() => SldsFlyoutSection(
  title: 'Support',
  items: [
    SldsFlyoutItem(
      title: 'Find help',
      description: 'Contact support',
      icon: const Icon(Icons.help_outline),
      onPressed: () {},
    ),
  ],
);
