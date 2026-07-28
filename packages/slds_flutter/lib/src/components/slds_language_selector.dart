import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import '../tokens/slds_tokens.dart';
import 'slds_bottom_sheet.dart';

/// A single selectable language entry in [SldsLanguageSelector].
class SldsLanguageOption {
  /// Creates a language option.
  const SldsLanguageOption({
    required this.code,
    required this.label,
  });

  /// Locale or language code, for example `en`, `si`, `ta`.
  final String code;

  /// Native display name, for example "English", "සිංහල", "தமிழ்".
  final String label;
}

/// Figma-backed language picker (`533:4788`), presented in a bottom sheet.
///
/// The application owns locale persistence and sheet presentation; this
/// widget renders the documented title and full-width language rows only.
class SldsLanguageSelector extends StatelessWidget {
  /// Creates a language selector sheet.
  const SldsLanguageSelector({
    super.key,
    required this.title,
    required this.languages,
    required this.selectedCode,
    required this.onSelected,
    this.semanticLabel,
  });

  /// Sheet heading, for example "Select Language".
  final String title;

  /// Selectable languages, in visual order.
  final List<SldsLanguageOption> languages;

  /// Currently active language code.
  final String selectedCode;

  /// Called with the activated language's code.
  final ValueChanged<String> onSelected;

  /// Optional accessible name for the sheet.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final colors = tokens.colors;
    return SldsBottomSheet(
      title: title,
      semanticLabel: semanticLabel,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var index = 0; index < languages.length; index++) ...[
            if (index > 0) const SizedBox(height: 10),
            _LanguageRow(
              option: languages[index],
              selected: languages[index].code == selectedCode,
              onTap: () => onSelected(languages[index].code),
              colors: colors,
              dimensions: tokens.dimensions,
              typography: tokens.typography,
            ),
          ],
        ],
      ),
    );
  }
}

class _LanguageRow extends StatelessWidget {
  const _LanguageRow({
    required this.option,
    required this.selected,
    required this.onTap,
    required this.colors,
    required this.dimensions,
    required this.typography,
  });

  final SldsLanguageOption option;
  final bool selected;
  final VoidCallback onTap;
  final SldsColorTokens colors;
  final SldsDimensionTokens dimensions;
  final SldsTypographyTokens typography;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        selected: selected,
        label: option.label,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(dimensions.radius2xl),
          child: Container(
            width: double.infinity,
            height: 56,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colors.buttonSecondaryBackground,
              // Figma's reference screen doesn't show a distinct selected
              // treatment; every row uses the same secondary border.
              border: Border.all(
                color: colors.buttonSecondaryBorder,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(dimensions.radius2xl),
            ),
            child: Center(
              child: Text(
                option.label,
                locale: Localizations.maybeLocaleOf(context),
                style: typography.title1.copyWith(
                  color: colors.buttonSecondaryLabel,
                ),
              ),
            ),
          ),
        ),
      );
}
