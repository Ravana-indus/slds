import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// A localized language action in the SLDS Masthead.
class SldsMastheadLanguage {
  /// Creates a Masthead language action.
  const SldsMastheadLanguage(
      {required this.label, this.selected = false, this.onPressed});

  /// Localized language label.
  final String label;

  /// Whether this is the active language.
  final bool selected;

  /// Switches the application language.
  final VoidCallback? onPressed;
}

/// Figma-backed government Masthead.
class SldsMasthead extends StatelessWidget {
  /// Creates a Masthead.
  const SldsMasthead(
      {super.key, required this.identity, required this.languages});

  /// Caller-owned government identity content.
  final Widget identity;

  /// Localized language actions in display order.
  final List<SldsMastheadLanguage> languages;
  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Container(
      constraints: const BoxConstraints(minHeight: 55),
      padding: EdgeInsets.symmetric(
          horizontal: tokens.dimensions.space32 + tokens.dimensions.space8,
          vertical: tokens.dimensions.space16),
      color: tokens.colors.mastheadBackground,
      child: LayoutBuilder(
          builder: (context, constraints) => Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                runSpacing: tokens.dimensions.space8,
                children: [
                  identity,
                  Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: tokens.dimensions.space8,
                      children: [
                        for (var i = 0; i < languages.length; i++) ...[
                          _Language(language: languages[i]),
                          if (i < languages.length - 1)
                            Container(width: 1, height: 16, color: Colors.white)
                        ]
                      ])
                ],
              )),
    );
  }
}

class _Language extends StatelessWidget {
  const _Language({required this.language});
  final SldsMastheadLanguage language;
  @override
  Widget build(BuildContext context) => TextButton(
      onPressed: language.onPressed,
      child: Text(language.label,
          style: context.slds.typography.body2.copyWith(
              color: language.selected
                  ? context.slds.colors.buttonPrimaryBackground
                  : Colors.white)));
}
