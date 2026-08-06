import 'package:flutter/material.dart';

import '../tokens/slds_tokens.dart';
import 'slds_theme_extension.dart';

/// Makes SLDS tokens available to the widget subtree.
class SldsTheme extends InheritedWidget {
  /// Creates an SLDS theme.
  const SldsTheme({super.key, required this.data, required super.child});

  /// Active token set.
  final SldsTokenSet data;

  /// Reads the active token set.
  ///
  /// Resolution order: the nearest [SldsTheme], then an [SldsThemeExtension]
  /// registered on the ambient Material theme, then light tokens. The middle
  /// step lets host applications configure SLDS entirely through
  /// `MaterialApp.theme` without also wrapping the tree in [SldsTheme].
  static SldsTokenSet of(BuildContext context) {
    final theme = context.dependOnInheritedWidgetOfExactType<SldsTheme>();
    if (theme != null) return theme.data;
    final fromMaterial = Theme.of(context).sldsTokens;
    if (fromMaterial != null) return fromMaterial;
    return SldsTokenSet.light();
  }

  @override
  bool updateShouldNotify(SldsTheme oldWidget) => data != oldWidget.data;
}

/// Convenience extension for token access.
extension SldsThemeX on BuildContext {
  /// Active SLDS tokens.
  SldsTokenSet get slds => SldsTheme.of(this);
}
