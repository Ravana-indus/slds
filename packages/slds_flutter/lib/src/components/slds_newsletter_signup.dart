import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_checkbox.dart';

/// Responsive newsletter-signup section from Figma `1097:3504`.
///
/// Content, legal copy, validation, and consent are application-owned so this
/// presentational SLDS component has no embedded English or policy links.
class SldsNewsletterSignup extends StatelessWidget {
  /// Creates a newsletter-signup section.
  const SldsNewsletterSignup({
    super.key,
    required this.title,
    required this.description,
    required this.emailPlaceholder,
    required this.emailController,
    required this.subscribeLabel,
    required this.consent,
    required this.onConsentChanged,
    required this.consentContent,
    required this.consentSemanticLabel,
    required this.onSubscribe,
    this.emailValidator,
    this.onEmailChanged,
    this.trailing,
  });

  /// Localized heading.
  final String title;

  /// Localized explanatory text.
  final String description;

  /// Localized email placeholder.
  final String emailPlaceholder;

  /// Application-owned email controller.
  final TextEditingController emailController;

  /// Localized subscribe action text.
  final String subscribeLabel;

  /// Controlled legal-consent state.
  final bool consent;

  /// Updates legal-consent state.
  final ValueChanged<bool> onConsentChanged;

  /// Localized consent text, optionally including application-owned links.
  final Widget consentContent;

  /// Accessible name of the consent checkbox.
  final String consentSemanticLabel;

  /// Submits the current email after standard form validation.
  final ValueChanged<String> onSubscribe;

  /// Optional email validator for the surrounding form workflow.
  final FormFieldValidator<String>? emailValidator;

  /// Reports email input changes.
  final ValueChanged<String>? onEmailChanged;

  /// Optional Figma-backed trailing action icon supplied by the application.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final formKey = GlobalKey<FormState>();
    return ColoredBox(
      color: tokens.colors.buttonPrimaryBackground,
      child: LayoutBuilder(builder: (context, constraints) {
        final compact = constraints.maxWidth < 800;
        final intro = _Intro(title: title, description: description);
        final form = _SignupForm(
          formKey: formKey,
          emailPlaceholder: emailPlaceholder,
          emailController: emailController,
          emailValidator: emailValidator,
          onEmailChanged: onEmailChanged,
          subscribeLabel: subscribeLabel,
          trailing: trailing,
          consent: consent,
          onConsentChanged: onConsentChanged,
          consentContent: consentContent,
          consentSemanticLabel: consentSemanticLabel,
          onSubscribe: onSubscribe,
        );
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1360),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: tokens.dimensions.space24,
                vertical: compact ? tokens.dimensions.space32 : 90,
              ),
              child: compact
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                          intro,
                          SizedBox(height: tokens.dimensions.space24),
                          form,
                        ])
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                          Expanded(flex: 2, child: intro),
                          SizedBox(width: tokens.dimensions.space24),
                          SizedBox(width: 449, child: form),
                        ]),
            ),
          ),
        );
      }),
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro({required this.title, required this.description});
  final String title;
  final String description;
  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Wrap(
        spacing: tokens.dimensions.space16,
        runSpacing: tokens.dimensions.space12,
        children: [
          Text(title,
              style: tokens.typography.display2
                  .copyWith(color: tokens.colors.textPrimary)),
          SizedBox(
              width: 456,
              child: Text(description,
                  style: tokens.typography.body1
                      .copyWith(color: tokens.colors.textPrimary))),
        ]);
  }
}

class _SignupForm extends StatelessWidget {
  const _SignupForm({
    required this.formKey,
    required this.emailPlaceholder,
    required this.emailController,
    required this.emailValidator,
    required this.onEmailChanged,
    required this.subscribeLabel,
    required this.trailing,
    required this.consent,
    required this.onConsentChanged,
    required this.consentContent,
    required this.consentSemanticLabel,
    required this.onSubscribe,
  });
  final GlobalKey<FormState> formKey;
  final String emailPlaceholder;
  final TextEditingController emailController;
  final FormFieldValidator<String>? emailValidator;
  final ValueChanged<String>? onEmailChanged;
  final String subscribeLabel;
  final Widget? trailing;
  final bool consent;
  final ValueChanged<bool> onConsentChanged;
  final Widget consentContent;
  final String consentSemanticLabel;
  final ValueChanged<String> onSubscribe;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Form(
      key: formKey,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        SizedBox(
          height: 52,
          child: TextFormField(
            controller: emailController,
            validator: emailValidator,
            onChanged: onEmailChanged,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              hintText: emailPlaceholder,
              filled: true,
              fillColor: tokens.colors.surfaceCard,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              border: OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(tokens.dimensions.radius2xl),
                borderSide: BorderSide(color: tokens.colors.inputBorderDefault),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(tokens.dimensions.radius2xl),
                borderSide: BorderSide(color: tokens.colors.inputBorderDefault),
              ),
            ),
          ),
        ),
        SizedBox(height: tokens.dimensions.space16),
        SizedBox(
          height: 48,
          child: OutlinedButton(
            onPressed: () {
              if (formKey.currentState?.validate() ?? true)
                onSubscribe(emailController.text);
            },
            style: OutlinedButton.styleFrom(
              alignment: Alignment.centerLeft,
              padding:
                  EdgeInsets.symmetric(horizontal: tokens.dimensions.space32),
              backgroundColor: tokens.colors.buttonSecondaryBackground,
              foregroundColor: tokens.colors.buttonSecondaryLabel,
              side: BorderSide(
                  color: tokens.colors.buttonSecondaryBorder, width: 2),
              shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(tokens.dimensions.radius2xl)),
            ),
            child: Row(children: [
              Text(subscribeLabel, style: tokens.typography.title1),
              const Spacer(),
              if (trailing != null) trailing!,
            ]),
          ),
        ),
        SizedBox(height: tokens.dimensions.space12),
        Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          SldsCheckbox(
            value: consent,
            onChanged: onConsentChanged,
            size: SldsCheckboxSize.defaultSize,
            semanticLabel: consentSemanticLabel,
          ),
          SizedBox(width: tokens.dimensions.space12),
          Expanded(child: consentContent),
        ]),
      ]),
    );
  }
}
