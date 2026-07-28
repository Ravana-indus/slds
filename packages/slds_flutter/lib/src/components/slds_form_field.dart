import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Optional per-instance visual overrides for [SldsFormField].
///
/// Use token overrides for app-wide branding. Use this style for a deliberate
/// local composition without creating a duplicate component variant.
class SldsFormFieldStyle {
  /// Creates local Form Field styling overrides.
  const SldsFormFieldStyle({
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.padding,
    this.childSpacing,
    this.legendTextStyle,
  });

  /// Fieldset fill.
  final Color? backgroundColor;

  /// Fieldset outline color.
  final Color? borderColor;

  /// Fieldset corner radius.
  final BorderRadiusGeometry? borderRadius;

  /// Inset around the child controls.
  final EdgeInsetsGeometry? padding;

  /// Vertical gap between child controls.
  final double? childSpacing;

  /// Legend typography.
  final TextStyle? legendTextStyle;
}

/// Groups related controls under the Figma Form Fieldset contract (`1097:5141`).
///
/// Use this for a logical group such as a mailing address. Use the individual
/// input component's label for each control inside the group; do not use this
/// component as a replacement for an individual input label.
class SldsFormField extends StatelessWidget {
  /// Creates a labelled group of related form controls.
  const SldsFormField({
    super.key,
    required this.label,
    required this.children,
    this.width,
    this.description,
    this.errorText,
    this.required = false,
    this.semanticLabel,
    this.style,
  }) : assert(children.length > 0, 'A form field group needs a child control.');

  /// Visible group legend, for example “Mailing Address”.
  final String label;

  /// Controls belonging to this logical group.
  final List<Widget> children;

  /// Optional fixed layout width. Figma's source instance is 600 px wide.
  final double? width;

  /// Optional group-level supporting guidance.
  final String? description;

  /// Optional group-level error. Individual controls retain their own errors.
  final String? errorText;

  /// Announces that the group contains required information.
  final bool required;

  /// Overrides the group name exposed to assistive technology.
  final String? semanticLabel;

  /// Per-instance visual overrides. Global brand changes belong in tokens.
  final SldsFormFieldStyle? style;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final colors = tokens.colors;
    final dimensions = tokens.dimensions;
    final inset = dimensions.space24 + dimensions.space8;
    final fieldStyle = style;
    final supportText = errorText ?? description;
    final supportColor = errorText == null ? colors.inputHelper : colors.error;
    final groupLabel = semanticLabel ?? '$label${required ? ', required' : ''}';

    return LayoutBuilder(
      builder: (context, constraints) {
        final requestedWidth = width ??
            (constraints.hasBoundedWidth ? constraints.maxWidth : null);
        final resolvedWidth =
            requestedWidth != null && constraints.hasBoundedWidth
                ? requestedWidth.clamp(0.0, constraints.maxWidth).toDouble()
                : requestedWidth;
        return Semantics(
          container: true,
          explicitChildNodes: true,
          label: groupLabel,
          child: SizedBox(
            width: resolvedWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color:
                            fieldStyle?.backgroundColor ?? colors.surfaceCard,
                        border: Border.all(
                          color:
                              fieldStyle?.borderColor ?? colors.borderDefault,
                          width: dimensions.controlBorderWidth,
                        ),
                        borderRadius: fieldStyle?.borderRadius ??
                            BorderRadius.circular(dimensions.radius3xl),
                      ),
                      child: Padding(
                        padding: fieldStyle?.padding ?? EdgeInsets.all(inset),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (var index = 0;
                                index < children.length;
                                index++) ...[
                              if (index > 0)
                                SizedBox(
                                  height: fieldStyle?.childSpacing ??
                                      dimensions.space24,
                                ),
                              children[index],
                            ],
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: inset - dimensions.space4,
                      top: -dimensions.space12,
                      child: ExcludeSemantics(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: fieldStyle?.backgroundColor ??
                                colors.surfaceCard,
                            borderRadius:
                                BorderRadius.circular(dimensions.radiusXl),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: dimensions.space4,
                              vertical: dimensions.space2,
                            ),
                            child: Text(
                              label,
                              locale: Localizations.maybeLocaleOf(context),
                              style: fieldStyle?.legendTextStyle ??
                                  tokens.typography.body1.copyWith(
                                    color: colors.inputLabel,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                if (supportText != null) ...[
                  SizedBox(height: dimensions.space6),
                  Semantics(
                    liveRegion: errorText != null,
                    child: Text(
                      supportText,
                      locale: Localizations.maybeLocaleOf(context),
                      style: tokens.typography.caption1
                          .copyWith(color: supportColor),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
