import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Controlled selected/deselected option from Figma Check Button `1164:7065`.
class SldsCheckButton extends StatelessWidget {
  /// Creates a check button.
  const SldsCheckButton({
    super.key,
    required this.label,
    required this.selected,
    this.onChanged,
    this.semanticLabel,
  });

  /// Localized option label.
  final String label;

  /// Selected state.
  final bool selected;

  /// Receives the next selected value.
  final ValueChanged<bool>? onChanged;

  /// Optional accessible name.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      button: onChanged != null,
      selected: selected,
      label: semanticLabel ?? label,
      child: Material(
        color: selected
            ? tokens.colors.buttonPrimaryBackground
            : tokens.colors.surfaceCard,
        child: InkWell(
          onTap: onChanged == null ? null : () => onChanged!(!selected),
          child: Container(
            constraints: const BoxConstraints(minHeight: 42),
            // Flutter's border occupies layout space. These insets preserve
            // Figma's 16px/8px visual offsets inside the 1px border.
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
            decoration: BoxDecoration(
              border: Border.all(
                color: selected
                    ? tokens.colors.buttonPrimaryBackground
                    : Colors.transparent,
              ),
            ),
            child: Text(label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: tokens.typography.timePickerLabel
                    .copyWith(color: tokens.colors.textPrimary)),
          ),
        ),
      ),
    );
  }
}
