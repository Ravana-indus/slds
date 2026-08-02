import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';

/// Figma-supported Back to Top visual states.
enum SldsBackToTopState { defaultState, hover, pressed }

/// A Figma-backed control that scrolls a host view back to its beginning.
class SldsBackToTop extends StatelessWidget {
  /// Creates a Back to Top control.
  const SldsBackToTop({
    super.key,
    required this.onPressed,
    required this.semanticLabel,
    this.state,
  });

  /// Called when the host should scroll to its start.
  final VoidCallback? onPressed;

  /// Localized accessible name for this icon-only control.
  final String semanticLabel;

  /// Optional forced Figma visual state for documentation and testing.
  final SldsBackToTopState? state;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: semanticLabel,
      child: FocusableActionDetector(
        enabled: onPressed != null,
        child: Builder(
          builder: (context) {
            final focused = Focus.of(context).hasFocus;
            return InkWell(
              onTap: onPressed,
              customBorder: const CircleBorder(),
              child: AnimatedContainer(
                duration: Duration.zero,
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  // Figma rests this control on the raised grey surface with
                  // the default border, not a white card with decorative grey.
                  color: state == SldsBackToTopState.pressed
                      ? tokens.colors.buttonPrimaryBackground
                      : tokens.colors.surfaceRaised,
                  border: Border.all(
                    color: state == SldsBackToTopState.pressed
                        ? tokens.colors.surfaceRaised
                        : state == SldsBackToTopState.hover
                            ? tokens.colors.buttonPrimaryBackground
                            : tokens.colors.borderDefault,
                  ),
                  boxShadow: focused ? sldsFocusRing(tokens) : null,
                ),
                child: const Center(
                  child: Icon(Icons.keyboard_arrow_up, size: 20),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
