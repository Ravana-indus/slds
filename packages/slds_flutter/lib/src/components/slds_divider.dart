import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_icon_button.dart';

/// The two arrangements supplied by the SLDS Figma Divider component set.
enum SldsDividerVariant { defaultLine, withButton }

/// A responsive, Figma-backed SLDS divider.
///
/// Use [withButton] when the separator exposes a caller-owned progressive
/// action. Its width always follows the available parent constraints.
class SldsDivider extends StatelessWidget {
  const SldsDivider({
    super.key,
    this.variant = SldsDividerVariant.defaultLine,
    this.label = 'Button',
    this.onPressed,
    this.semanticLabel,
  });

  final SldsDividerVariant variant;
  final String label;
  final VoidCallback? onPressed;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final line = Expanded(
        child: Divider(
            height: 1, thickness: 1, color: tokens.colors.disabledBackground));
    if (variant == SldsDividerVariant.defaultLine) {
      return Semantics(
          label: semanticLabel,
          child: Divider(
              height: 1, thickness: 1, color: tokens.colors.disabledBackground));
    }
    return Semantics(
      label: semanticLabel ?? label,
      child: Row(children: [
        line,
        SizedBox(
          height: 28,
          child: Semantics(
            button: onPressed != null,
            enabled: onPressed != null,
            child: InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const SizedBox.square(
                    dimension: 16,
                    child: FittedBox(child: SldsIconButtonPlusIcon()),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Text(label,
                        style: tokens.typography.buttonSmallLabel
                            .copyWith(color: tokens.colors.textPrimary)),
                  ),
                ]),
              ),
            ),
          ),
        ),
        line,
      ]),
    );
  }
}
