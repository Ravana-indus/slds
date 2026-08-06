import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_checkbox.dart';

/// Figma Cookie component layouts.
enum SldsCookieConsentType { defaultState, expanded, minimal }

/// An application-owned cookie preference category.
class SldsCookiePreference {
  /// Creates a consent preference category.
  const SldsCookiePreference({
    required this.label,
    required this.value,
    this.required = false,
    this.onChanged,
  });

  /// Localized visible label.
  final String label;

  /// Current controlled value.
  final bool value;

  /// Whether the preference cannot be disabled.
  final bool required;

  /// Controlled change callback.
  final ValueChanged<bool>? onChanged;
}

/// Figma-backed Cookie consent panel.
class SldsCookieConsent extends StatelessWidget {
  /// Creates a Cookie consent panel.
  const SldsCookieConsent({
    super.key,
    required this.type,
    required this.title,
    required this.body,
    required this.rejectLabel,
    required this.acceptLabel,
    required this.onReject,
    required this.onAccept,
    this.link,
    this.footer,
    this.preferencesLabel,
    this.closeLabel,
    this.onPreferences,
    this.onClose,
    this.preferences = const [],
    this.width,
  });

  /// Default, Expanded, or Minimal Figma layout.
  final SldsCookieConsentType type;

  /// Localized heading. Omit for Minimal.
  final String? title;

  /// Localized consent explanation.
  final String body;

  /// Optional caller-owned link displayed inline with the body.
  final Widget? link;

  /// Optional localized closing note for Default and Expanded layouts.
  final String? footer;

  /// Localized reject action label.
  final String rejectLabel;

  /// Localized accept action label.
  final String acceptLabel;

  /// Reject action.
  final VoidCallback? onReject;

  /// Accept action.
  final VoidCallback? onAccept;

  /// Localized preferences action label.
  final String? preferencesLabel;

  /// Localized close action label.
  final String? closeLabel;

  /// Preferences action.
  final VoidCallback? onPreferences;

  /// Close action.
  final VoidCallback? onClose;

  /// Controlled categories shown by the Expanded layout.
  final List<SldsCookiePreference> preferences;

  /// Optional reference-width override; it never exceeds its parent width.
  final double? width;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final minimal = type == SldsCookieConsentType.minimal;
    return LayoutBuilder(
      builder: (context, constraints) {
        final desired = width ?? (minimal ? 560.0 : 360.0);
        final resolved = constraints.hasBoundedWidth
            ? desired.clamp(0.0, constraints.maxWidth).toDouble()
            : desired;
        final actions = _Actions(
          minimal: minimal,
          rejectLabel: rejectLabel,
          acceptLabel: acceptLabel,
          preferencesLabel: preferencesLabel,
          closeLabel: closeLabel,
          onReject: onReject,
          onAccept: onAccept,
          onPreferences: onPreferences,
          onClose: onClose,
        );
        return Container(
          width: resolved,
          padding: EdgeInsets.all(
              minimal ? tokens.dimensions.space20 : tokens.dimensions.space24),
          decoration: BoxDecoration(
            color: tokens.colors.surfaceCard,
            border: Border.all(color: tokens.colors.borderDecorative),
            borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
            boxShadow: [
              BoxShadow(
                  color: tokens.colors.shadowColor.withAlpha(31),
                  offset: Offset(0, 10),
                  blurRadius: 15,
                  spreadRadius: -3)
            ],
          ),
          child: minimal
              ? Row(children: [
                  Expanded(child: _Body(body: body, link: link)),
                  const SizedBox(width: 10),
                  actions
                ])
              : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  if (title != null)
                    Text(title!, style: tokens.typography.desktopTitle1),
                  if (title != null)
                    SizedBox(height: tokens.dimensions.space20),
                  _Body(body: body, link: link),
                  if (footer != null) ...[
                    SizedBox(height: tokens.dimensions.space20),
                    Text(footer!, style: tokens.typography.body2)
                  ],
                  if (type == SldsCookieConsentType.expanded &&
                      preferences.isNotEmpty) ...[
                    SizedBox(height: tokens.dimensions.space20),
                    _Preferences(items: preferences)
                  ],
                  SizedBox(height: tokens.dimensions.space20),
                  actions,
                ]),
        );
      },
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.body, this.link});
  final String body;
  final Widget? link;
  @override
  Widget build(BuildContext context) => Wrap(children: [
        Text(body, style: context.slds.typography.body2),
        if (link != null) link!
      ]);
}

class _Preferences extends StatelessWidget {
  const _Preferences({required this.items});
  final List<SldsCookiePreference> items;
  @override
  Widget build(BuildContext context) => Column(
        children: [
          for (final item in items)
            Row(children: [
              SldsCheckbox(
                  value: item.value,
                  label: item.label,
                  onChanged: item.required ? null : item.onChanged),
            ])
        ],
      );
}

class _Actions extends StatelessWidget {
  const _Actions(
      {required this.minimal,
      required this.rejectLabel,
      required this.acceptLabel,
      required this.onReject,
      required this.onAccept,
      this.preferencesLabel,
      this.closeLabel,
      this.onPreferences,
      this.onClose});
  final bool minimal;
  final String rejectLabel;
  final String acceptLabel;
  final VoidCallback? onReject;
  final VoidCallback? onAccept;
  final String? preferencesLabel;
  final String? closeLabel;
  final VoidCallback? onPreferences;
  final VoidCallback? onClose;
  @override
  Widget build(BuildContext context) {
    final buttons = [
      _Action(label: rejectLabel, primary: false, onPressed: onReject),
      _Action(label: acceptLabel, primary: true, onPressed: onAccept),
    ];
    if (minimal)
      return Row(mainAxisSize: MainAxisSize.min, children: [
        SizedBox(width: 100, child: buttons.first),
        const SizedBox(width: 10),
        SizedBox(width: 100, child: buttons.last),
      ]);
    return Column(children: [
      Row(children: [
        Expanded(child: buttons.first),
        const SizedBox(width: 12),
        Expanded(child: buttons.last),
      ]),
      if (preferencesLabel != null || closeLabel != null) ...[
        const SizedBox(height: 12),
        Row(children: [
          if (preferencesLabel != null)
            Expanded(
                child: _Action(
                    label: preferencesLabel!,
                    primary: false,
                    onPressed: onPreferences)),
          if (closeLabel != null) ...[
            if (preferencesLabel != null) const SizedBox(width: 12),
            Expanded(
                child: _Action(
                    label: closeLabel!, primary: false, onPressed: onClose))
          ]
        ])
      ]
    ]);
  }
}

class _Action extends StatelessWidget {
  const _Action({required this.label, required this.primary, this.onPressed});
  final String label;
  final bool primary;
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    final c = context.slds.colors;
    // A bare InkWell exposes no button role, so the action reads as plain text
    // to a screen reader without this.
    return Semantics(
        button: true,
        enabled: onPressed != null,
        label: label,
        onTap: onPressed,
        // The inner Text would otherwise form its own node, leaving the button
        // role on a separate, unlabelled one.
        excludeSemantics: true,
        child: SizedBox(
            height: 36,
            child: Material(
                color: primary ? c.buttonPrimaryBackground : c.surfaceCard,
                borderRadius:
                    BorderRadius.circular(context.slds.dimensions.radiusXl),
                child: InkWell(
                    onTap: onPressed,
                    borderRadius:
                        BorderRadius.circular(context.slds.dimensions.radiusXl),
                    child: Container(
                        alignment: Alignment.center,
                        decoration: primary
                            ? null
                            : BoxDecoration(
                                border: Border.all(color: c.borderDecorative),
                                borderRadius: BorderRadius.circular(
                                    context.slds.dimensions.radiusXl)),
                        child: Text(label,
                            style: context.slds.typography.body1))))));
  }
}
