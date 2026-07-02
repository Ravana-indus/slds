import 'package:flutter/widgets.dart';

import '../tokens/slds_tokens.dart';

/// Token-bound focus decoration used across interactive components.
List<BoxShadow> sldsFocusRing(SldsTokenSet tokens) {
  return [
    BoxShadow(
      color: tokens.colors.focusRing,
      spreadRadius: tokens.dimensions.focusRingSpread,
      blurRadius: tokens.dimensions.space0,
    ),
    BoxShadow(
      color: tokens.colors.focusHalo,
      spreadRadius: tokens.dimensions.space0,
      blurRadius: tokens.dimensions.space6,
    ),
  ];
}
