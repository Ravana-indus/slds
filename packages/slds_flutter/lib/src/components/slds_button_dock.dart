import 'package:flutter/widgets.dart';

import '../theme/slds_theme.dart';
import 'slds_button.dart';

/// A single action inside a [SldsButtonDock].
class SldsButtonDockAction {
  /// Creates a dock action.
  const SldsButtonDockAction({
    required this.label,
    this.onPressed,
    this.semanticLabel,
  });

  /// Localized button label.
  final String label;

  /// Tap callback. A null callback renders the button disabled.
  final VoidCallback? onPressed;

  /// Optional accessible name when it differs from [label].
  final String? semanticLabel;
}

/// Figma Button Dock — the mobile bottom action stack.
///
/// Each slot is optional, mirroring the Figma component's `primaryButton`,
/// `secondaryButton`, and `ghostButton` toggles. Figma fixes the order as
/// Primary, then Secondary, then Ghost, and always renders extra-large
/// full-width buttons, so those are not caller-configurable.
///
/// The dock draws no background of its own; place it over the page surface or
/// inside a caller-owned safe-area container.
class SldsButtonDock extends StatelessWidget {
  /// Creates a Button Dock.
  const SldsButtonDock({
    super.key,
    this.primary,
    this.secondary,
    this.ghost,
    this.width,
  });

  /// Leading primary action.
  final SldsButtonDockAction? primary;

  /// Optional secondary action.
  final SldsButtonDockAction? secondary;

  /// Optional ghost action, always rendered last.
  final SldsButtonDockAction? ghost;

  /// Optional width. The parent constraint remains the final bound; when
  /// omitted in an unbounded context the Figma mobile width is used.
  final double? width;

  /// Figma's mobile dock reference width.
  static const double referenceWidth = 393;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final actions = <(SldsButtonDockAction, SldsButtonVariant)>[
      if (primary != null) (primary!, SldsButtonVariant.primary),
      if (secondary != null) (secondary!, SldsButtonVariant.secondary),
      if (ghost != null) (ghost!, SldsButtonVariant.ghost),
    ];
    if (actions.isEmpty) {
      return const SizedBox.shrink();
    }
    return LayoutBuilder(builder: (context, constraints) {
      final desired = width ?? referenceWidth;
      final resolved = constraints.hasBoundedWidth
          ? desired.clamp(0.0, constraints.maxWidth).toDouble()
          : desired;
      return SizedBox(
        width: resolved,
        child: Padding(
          padding: EdgeInsets.all(tokens.dimensions.space16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var index = 0; index < actions.length; index++) ...[
                if (index > 0) SizedBox(height: tokens.dimensions.space12),
                SldsButton.label(
                  label: actions[index].$1.label,
                  onPressed: actions[index].$1.onPressed,
                  variant: actions[index].$2,
                  size: SldsButtonSize.extraLarge,
                  semanticLabel: actions[index].$1.semanticLabel,
                ),
              ],
            ],
          ),
        ),
      );
    });
  }
}
