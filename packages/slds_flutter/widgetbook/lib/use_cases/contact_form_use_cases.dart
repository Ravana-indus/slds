import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Default',
  type: SldsContactForm,
  path: '[Input]/Contact Form',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1097-3669',
)
Widget contactFormUseCase(BuildContext context) => _ContactFormDemo();

class _ContactFormDemo extends StatefulWidget {
  @override
  State<_ContactFormDemo> createState() => _ContactFormDemoState();
}

class _ContactFormDemoState extends State<_ContactFormDemo> {
  final _name = TextEditingController(),
      _email = TextEditingController(),
      _subject = TextEditingController(),
      _message = TextEditingController();
  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _subject.dispose();
    _message.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SldsContactForm(
    title: 'Contact us',
    description:
        'Get updates from the Ministry of Finance on taxes and policies.',
    nameLabel: 'Name',
    namePlaceholder: 'Enter your name here',
    emailLabel: 'Email',
    emailPlaceholder: 'info@example.com',
    subjectLabel: 'Subject',
    subjectPlaceholder: 'General inquiry',
    messageLabel: 'Description',
    messagePlaceholder: 'Your message details',
    submitLabel: 'Submit message',
    nameController: _name,
    emailController: _email,
    subjectController: _subject,
    messageController: _message,
    onSubmit: (_) {},
  );
}
