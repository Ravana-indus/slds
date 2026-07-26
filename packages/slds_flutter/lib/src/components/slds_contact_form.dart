import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_input.dart';
import 'slds_text_area.dart';

/// Controlled values submitted by [SldsContactForm].
class SldsContactFormData {
  /// Creates a contact-form payload.
  const SldsContactFormData({
    required this.name,
    required this.email,
    required this.subject,
    required this.description,
  });
  final String name;
  final String email;
  final String subject;
  final String description;
}

/// Responsive Contact Form composite based on Figma `1097:3669`.
class SldsContactForm extends StatelessWidget {
  /// Creates an SLDS Contact Form.
  const SldsContactForm({
    super.key,
    required this.title,
    required this.description,
    required this.nameLabel,
    required this.namePlaceholder,
    required this.emailLabel,
    required this.emailPlaceholder,
    required this.subjectLabel,
    required this.subjectPlaceholder,
    required this.messageLabel,
    required this.messagePlaceholder,
    required this.submitLabel,
    required this.nameController,
    required this.emailController,
    required this.subjectController,
    required this.messageController,
    required this.onSubmit,
    this.nameValidator,
    this.emailValidator,
    this.messageValidator,
    this.maxMessageLength = 300,
  });
  final String title;
  final String description;
  final String nameLabel;
  final String namePlaceholder;
  final String emailLabel;
  final String emailPlaceholder;
  final String subjectLabel;
  final String subjectPlaceholder;
  final String messageLabel;
  final String messagePlaceholder;
  final String submitLabel;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController subjectController;
  final TextEditingController messageController;
  final ValueChanged<SldsContactFormData> onSubmit;
  final FormFieldValidator<String>? nameValidator;
  final FormFieldValidator<String>? emailValidator;
  final FormFieldValidator<String>? messageValidator;
  final int maxMessageLength;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final formKey = GlobalKey<FormState>();
    return LayoutBuilder(builder: (context, constraints) {
      const referenceWidth = 600.0;
      final desired =
          constraints.hasBoundedWidth ? constraints.maxWidth : referenceWidth;
      final width = desired.clamp(0.0, referenceWidth).toDouble();
      return Container(
        width: width,
        padding: EdgeInsets.all(tokens.dimensions.space32),
        decoration: BoxDecoration(
          color: tokens.colors.surfaceCard,
          border: Border.all(color: tokens.colors.borderDefault),
          borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
        ),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(title, style: tokens.typography.desktopHeading2),
                  SizedBox(height: tokens.dimensions.space8),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 300),
                    child: Text(description, style: tokens.typography.body1),
                  ),
                  SizedBox(height: tokens.dimensions.space32),
                  _FormFields(
                    nameLabel: nameLabel,
                    namePlaceholder: namePlaceholder,
                    nameController: nameController,
                    emailLabel: emailLabel,
                    emailPlaceholder: emailPlaceholder,
                    emailController: emailController,
                    subjectLabel: subjectLabel,
                    subjectPlaceholder: subjectPlaceholder,
                    subjectController: subjectController,
                    messageLabel: messageLabel,
                    messagePlaceholder: messagePlaceholder,
                    messageController: messageController,
                    nameValidator: nameValidator,
                    emailValidator: emailValidator,
                    messageValidator: messageValidator,
                    maxMessageLength: maxMessageLength,
                  ),
                  SizedBox(height: tokens.dimensions.space24),
                  _SubmitButton(
                    label: submitLabel,
                    onPressed: () {
                      if (formKey.currentState?.validate() ?? true) {
                        onSubmit(SldsContactFormData(
                          name: nameController.text,
                          email: emailController.text,
                          subject: subjectController.text,
                          description: messageController.text,
                        ));
                      }
                    },
                  ),
                ]),
          ),
        ),
      );
    });
  }
}

class _FormFields extends StatelessWidget {
  const _FormFields({
    required this.nameLabel,
    required this.namePlaceholder,
    required this.nameController,
    required this.emailLabel,
    required this.emailPlaceholder,
    required this.emailController,
    required this.subjectLabel,
    required this.subjectPlaceholder,
    required this.subjectController,
    required this.messageLabel,
    required this.messagePlaceholder,
    required this.messageController,
    required this.nameValidator,
    required this.emailValidator,
    required this.messageValidator,
    required this.maxMessageLength,
  });
  final String nameLabel,
      namePlaceholder,
      emailLabel,
      emailPlaceholder,
      subjectLabel,
      subjectPlaceholder,
      messageLabel,
      messagePlaceholder;
  final TextEditingController nameController,
      emailController,
      subjectController,
      messageController;
  final FormFieldValidator<String>? nameValidator,
      emailValidator,
      messageValidator;
  final int maxMessageLength;
  @override
  Widget build(BuildContext context) {
    final gap = context.slds.dimensions.space24;
    return Column(children: [
      SldsInput(
          label: nameLabel,
          placeholder: namePlaceholder,
          required: true,
          controller: nameController,
          validator: nameValidator,
          textInputAction: TextInputAction.next,
          width: double.infinity),
      SizedBox(height: gap),
      SldsInput(
          label: emailLabel,
          placeholder: emailPlaceholder,
          required: true,
          controller: emailController,
          validator: emailValidator,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          width: double.infinity),
      SizedBox(height: gap),
      SldsInput(
          label: subjectLabel,
          placeholder: subjectPlaceholder,
          controller: subjectController,
          textInputAction: TextInputAction.next,
          width: double.infinity),
      SizedBox(height: gap),
      SldsTextArea(
          label: messageLabel,
          placeholder: messagePlaceholder,
          required: true,
          controller: messageController,
          validator: messageValidator,
          maxLength: maxMessageLength,
          width: double.infinity),
    ]);
  }
}

class _SubmitButton extends StatelessWidget {
  const _SubmitButton({required this.label, required this.onPressed});
  final String label;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(tokens.dimensions.radius2xl),
        child: Container(
          height: tokens.dimensions.buttonHeightLarge,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: tokens.colors.buttonPrimaryBackground,
              borderRadius: BorderRadius.circular(tokens.dimensions.radius2xl)),
          child: Text(label,
              style: tokens.typography.title1
                  .copyWith(color: tokens.colors.buttonPrimaryLabel)),
        ),
      ),
    );
  }
}
