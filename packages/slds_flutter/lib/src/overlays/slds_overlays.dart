import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import '../tokens/slds_tokens.dart';

/// Presentation helpers for the SLDS overlay components.
///
/// The components themselves stay presentational — they render a dialog body
/// or a sheet body and report callbacks. These helpers own the part every
/// application would otherwise rewrite: routes, barriers, safe areas,
/// dismissal, and returning a result.
///
/// Each helper re-provides the caller's token set inside the route. A route
/// builds under the [Navigator], so a wrapper mounted below it would not be
/// visible to the overlay, and the overlay would silently fall back to light
/// tokens in a dark or branded app.
Widget _withTokens(SldsTokenSet tokens, Widget child) =>
    SldsTheme(data: tokens, child: child);

/// Presents [builder] as a modal dialog and completes with the value passed to
/// `Navigator.pop`.
///
/// [barrierLabel] is the name screen readers announce for the scrim; it should
/// be localized, and defaults to the platform's own "dismiss" wording.
Future<T?> showSldsDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
  String? barrierLabel,
  bool useRootNavigator = true,
}) {
  final tokens = context.slds;
  return showDialog<T>(
    context: context,
    useRootNavigator: useRootNavigator,
    barrierDismissible: barrierDismissible,
    barrierColor: tokens.colors.shadowColor.withAlpha(
      tokens.dimensions.elevationAlpha,
    ),
    barrierLabel: barrierLabel ??
        MaterialLocalizations.of(context).modalBarrierDismissLabel,
    builder: (routeContext) => _withTokens(
      tokens,
      Center(
        child: Padding(
          // Keeps the dialog clear of the screen edges on a small phone.
          padding: EdgeInsets.all(tokens.dimensions.space16),
          child: Material(
            type: MaterialType.transparency,
            child: builder(routeContext),
          ),
        ),
      ),
    ),
  );
}

/// Presents [builder] as a modal bottom sheet and completes with the value
/// passed to `Navigator.pop`.
///
/// The sheet is scroll-controlled so a tall body — or a body that grew because
/// the user raised their text size — scrolls instead of overflowing, and it
/// never covers the status bar.
Future<T?> showSldsBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isDismissible = true,
  bool enableDrag = true,
  String? barrierLabel,
  bool useRootNavigator = true,
}) {
  final tokens = context.slds;
  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: useRootNavigator,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    barrierColor: tokens.colors.shadowColor.withAlpha(
      tokens.dimensions.elevationAlpha,
    ),
    barrierLabel: barrierLabel ??
        MaterialLocalizations.of(context).modalBarrierDismissLabel,
    builder: (routeContext) => _withTokens(
      tokens,
      Padding(
        // Lifts the sheet above the keyboard when it hosts a field.
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(routeContext).bottom,
        ),
        child: builder(routeContext),
      ),
    ),
  );
}

/// A handle to a snackbar presented by [showSldsSnackbar].
class SldsSnackbarController {
  SldsSnackbarController._(this._entry, this._timer);

  final OverlayEntry _entry;
  final Timer? _timer;
  var _dismissed = false;

  /// Removes the snackbar early. Safe to call more than once.
  void dismiss() {
    if (_dismissed) return;
    _dismissed = true;
    _timer?.cancel();
    _entry.remove();
  }
}

/// Presents [child] — normally an `SldsSnackbar` — above the current screen.
///
/// Figma's snackbar is a floating element rather than a Material `SnackBar`,
/// so this uses an overlay entry instead of `ScaffoldMessenger`: it keeps the
/// SLDS geometry, works without a `Scaffold`, and does not displace page
/// content. Pass a null [duration] for a snackbar that stays until dismissed.
SldsSnackbarController showSldsSnackbar({
  required BuildContext context,
  required Widget child,
  Duration? duration = const Duration(seconds: 4),
  bool useRootOverlay = true,
}) {
  final tokens = context.slds;
  final overlay = Overlay.of(context, rootOverlay: useRootOverlay);

  late final OverlayEntry entry;
  late final SldsSnackbarController controller;

  entry = OverlayEntry(
    builder: (overlayContext) => _withTokens(
      tokens,
      Positioned(
        left: tokens.dimensions.space16,
        right: tokens.dimensions.space16,
        bottom: MediaQuery.paddingOf(overlayContext).bottom +
            tokens.dimensions.space16,
        child: Material(
          type: MaterialType.transparency,
          // A snackbar reports status; announcing it as one live region keeps
          // a screen reader from reading the title and body as separate,
          // unrelated updates.
          child: Semantics(
            liveRegion: true,
            container: true,
            child: child,
          ),
        ),
      ),
    ),
  );

  Timer? timer;
  if (duration != null) {
    timer = Timer(duration, () => controller.dismiss());
  }
  controller = SldsSnackbarController._(entry, timer);

  overlay.insert(entry);
  return controller;
}
