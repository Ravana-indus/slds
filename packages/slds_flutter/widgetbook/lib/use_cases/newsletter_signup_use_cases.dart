import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Default',
  type: SldsNewsletterSignup,
  path: '[Input]/Newsletter signup',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1097-3504',
)
Widget newsletterSignupUseCase(BuildContext context) => _NewsletterSignupDemo();

class _NewsletterSignupDemo extends StatefulWidget {
  @override
  State<_NewsletterSignupDemo> createState() => _NewsletterSignupDemoState();
}

class _NewsletterSignupDemoState extends State<_NewsletterSignupDemo> {
  final _controller = TextEditingController();
  var _consent = false;
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SldsNewsletterSignup(
    title: 'Stay up to date',
    description:
        'Receive timely updates directly from the Ministry of Finance.',
    emailPlaceholder: 'Email address',
    emailController: _controller,
    subscribeLabel: 'Subscribe',
    consent: _consent,
    onConsentChanged: (value) => setState(() => _consent = value),
    consentContent: const Text('I accept the terms of use and privacy policy.'),
    consentSemanticLabel: 'Accept terms',
    onSubscribe: (_) {},
    trailing: const Icon(Icons.chevron_right),
  );
}
