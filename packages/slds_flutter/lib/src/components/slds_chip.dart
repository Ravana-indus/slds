import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_avatar.dart';
import 'slds_state.dart';

/// The four content combinations in the SLDS Figma Chips component set.
enum SldsChipVariant { imageLabelRemove, iconLabelRemove, labelRemove, label }

/// A Figma-backed SLDS Chip.
///
/// It hugs its content (rather than applying a fixed Figma-frame width) and
/// clips long labels safely inside a constrained parent.
class SldsChip extends StatelessWidget {
  const SldsChip({
    super.key,
    required this.label,
    this.variant = SldsChipVariant.label,
    this.compact = false,
    this.leading,
    this.avatar,
    this.onDeleted,
    this.semanticLabel,
    @Deprecated('Chip has no generic Figma states. Use enabled and variant.')
    this.state,
  });

  final String label;
  final SldsChipVariant variant;

  /// Figma `Compact` property.
  final bool compact;
  final Widget? leading;
  final SldsAvatar? avatar;
  final VoidCallback? onDeleted;
  final String? semanticLabel;
  final SldsComponentState? state;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final hasImage = variant == SldsChipVariant.imageLabelRemove;
    final hasIcon = variant == SldsChipVariant.iconLabelRemove;
    final removable = variant != SldsChipVariant.label;
    final enabled = state != SldsComponentState.disabled &&
        state != SldsComponentState.loading;
    final left = hasImage || hasIcon ? 4.0 : 8.0;
    final gap = hasImage ? 12.0 : 4.0;
    final leadSize =
        hasImage ? (compact ? 16.0 : 20.0) : (compact ? 14.0 : 20.0);
    final removeSize = compact ? 14.0 : 16.0;
    final lead = hasImage
        ? (avatar ?? const SldsAvatar())
        : hasIcon
            ? (leading ?? const Icon(Icons.add, size: 16))
            : null;

    return Semantics(
      label: semanticLabel ?? label,
      enabled: enabled,
      child: Container(
        height: compact ? 24 : 28,
        padding: EdgeInsets.only(left: left, right: 8, top: 4, bottom: 4),
        decoration: BoxDecoration(
          color: tokens.colors.badgeNeutralBackground,
          borderRadius: BorderRadius.circular(tokens.dimensions.radiusFull),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (lead != null) ...[
            IconTheme.merge(
              data: IconThemeData(
                  color: tokens.colors.textPrimary, size: leadSize),
              child: SizedBox.square(
                dimension: leadSize,
                child: FittedBox(fit: BoxFit.contain, child: lead),
              ),
            ),
            SizedBox(width: gap),
          ],
          Flexible(
            child: Text(
              label,
              locale: Localizations.maybeLocaleOf(context),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: (compact
                      ? tokens.typography.caption1
                      : tokens.typography.body1)
                  .copyWith(color: tokens.colors.textPrimary),
            ),
          ),
          if (removable) ...[
            const SizedBox(width: 4),
            Semantics(
              button: true,
              enabled: enabled && onDeleted != null,
              label: 'Remove $label',
              child: InkWell(
                onTap: enabled ? onDeleted : null,
                borderRadius: BorderRadius.circular(8),
                child: SizedBox.square(
                  dimension: removeSize,
                  child: Icon(Icons.close, size: compact ? 9 : 10),
                ),
              ),
            ),
          ],
        ]),
      ),
    );
  }
}
