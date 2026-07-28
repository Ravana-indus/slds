import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import '../tokens/slds_tokens.dart';
import 'slds_state.dart';

/// Content variants from the SLDS Tooltip Figma component set.
enum SldsTooltipVariant { title, titleDescription, action }

/// Figma-backed SLDS tooltip panel and optional interactive tooltip trigger.
///
/// Without [trigger], this renders the panel directly for catalog pages and
/// composed layouts. With [trigger], the same panel opens in an overlay on
/// hover, keyboard focus, tap, Enter, or Space, and is not clipped by scroll
/// containers.
class SldsTooltip extends StatefulWidget {
  /// Creates an SLDS tooltip.
  const SldsTooltip({
    super.key,
    required this.title,
    this.description,
    this.detail,
    this.actionLabel,
    this.onAction,
    this.variant = SldsTooltipVariant.titleDescription,
    this.trigger,
    this.semanticLabel,
    @Deprecated('Tooltip has no generic Figma state.') this.state,
  });

  /// Tooltip heading.
  final String title;

  /// Supporting body copy for rich variants.
  final String? description;

  /// Progress detail for the action variant, for example `1 of 5`.
  final String? detail;

  /// Localized action label for the action variant.
  final String? actionLabel;

  /// Called by the action button.
  final VoidCallback? onAction;

  /// Figma content variant.
  final SldsTooltipVariant variant;

  /// Optional target that receives built-in tooltip interaction behavior.
  final Widget? trigger;

  /// Accessible label for a trigger; defaults to [title].
  final String? semanticLabel;

  /// Legacy generic state retained only during the Alpha migration.
  final SldsComponentState? state;

  @override
  State<SldsTooltip> createState() => _SldsTooltipState();
}

class _SldsTooltipState extends State<SldsTooltip> {
  final _link = LayerLink();
  OverlayEntry? _overlay;

  @override
  void dispose() {
    _hide();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.trigger == null) return _panel(context);
    return CompositedTransformTarget(
      link: _link,
      child: FocusableActionDetector(
        onShowHoverHighlight: (hovered) => hovered ? _show() : _hide(),
        onShowFocusHighlight: (focused) => focused ? _show() : _hide(),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (_) {
            _overlay == null ? _show() : _hide();
            return null;
          }),
        },
        child: Semantics(
          button: true,
          label: widget.semanticLabel ?? widget.title,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _show,
            child: widget.trigger,
          ),
        ),
      ),
    );
  }

  void _show() {
    if (!mounted || _overlay != null) return;
    _overlay = OverlayEntry(
      builder: (overlayContext) => CompositedTransformFollower(
        link: _link,
        targetAnchor: Alignment.bottomCenter,
        followerAnchor: Alignment.topCenter,
        offset: Offset(0, context.slds.dimensions.space6),
        child: Material(
          type: MaterialType.transparency,
          child: _panel(overlayContext),
        ),
      ),
    );
    Overlay.of(context, rootOverlay: true).insert(_overlay!);
  }

  void _hide() {
    _overlay?.remove();
    _overlay = null;
  }

  Widget _panel(BuildContext context) {
    final tokens = context.slds;
    final titleOnly = widget.variant == SldsTooltipVariant.title;
    final background = tokens.colors.tooltipBackground;
    final text = tokens.colors.tooltipText;
    return Semantics(
      liveRegion: true,
      label: widget.title,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width - 32,
        ),
        child: SizedBox(
          width: titleOnly
              ? tokens.dimensions.tooltipTitleWidth
              : tokens.dimensions.tooltipWidth,
          child: DecoratedBox(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: tokens.colors.textPrimary.withAlpha(26),
                  blurRadius: 6,
                  spreadRadius: -1,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomPaint(
                  size: Size(
                    tokens.dimensions.tooltipArrowWidth,
                    tokens.dimensions.tooltipArrowHeight,
                  ),
                  painter: _TooltipArrowPainter(background),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: background,
                    borderRadius:
                        BorderRadius.circular(tokens.dimensions.radiusXl),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: tokens.dimensions.space12,
                      vertical: titleOnly
                          ? tokens.dimensions.space8
                          : tokens.dimensions.space12,
                    ),
                    child: DefaultTextStyle.merge(
                      style: tokens.typography.caption1.copyWith(color: text),
                      child: titleOnly
                          ? _titleOnly(context)
                          : _rich(context, text),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _titleOnly(BuildContext context) {
    final tokens = context.slds;
    return Text(
      widget.title,
      locale: Localizations.maybeLocaleOf(context),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: _caption2(tokens),
    );
  }

  Widget _rich(BuildContext context, Color text) {
    final tokens = context.slds;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                widget.title,
                locale: Localizations.maybeLocaleOf(context),
                style: tokens.typography.title1.copyWith(
                  color: text,
                  fontSize: 18,
                  height: 24 / 18,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (widget.variant == SldsTooltipVariant.action)
              Icon(Icons.close,
                  size: tokens.dimensions.iconSizeMedium, color: text),
          ],
        ),
        if (widget.description != null) ...[
          SizedBox(height: tokens.dimensions.space2),
          Text(
            widget.description!,
            locale: Localizations.maybeLocaleOf(context),
            style: _caption2(tokens),
          ),
        ],
        if (widget.variant == SldsTooltipVariant.action) ...[
          SizedBox(height: tokens.dimensions.space2),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (widget.detail != null)
                Text(widget.detail!, style: _caption2(tokens)),
              if (widget.actionLabel != null) _actionButton(context),
            ],
          ),
        ],
      ],
    );
  }

  TextStyle _caption2(SldsTokenSet tokens) =>
      tokens.typography.caption1.copyWith(fontSize: 11, height: 20 / 11);

  Widget _actionButton(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      button: true,
      enabled: widget.onAction != null,
      label: widget.actionLabel,
      child: GestureDetector(
        onTap: widget.onAction,
        child: SizedBox(
          height: 28,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: tokens.colors.buttonSecondaryBackground,
              border: Border.all(color: tokens.colors.buttonSecondaryBorder),
              borderRadius: BorderRadius.circular(tokens.dimensions.radiusXl),
            ),
            child: Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: tokens.dimensions.space8),
              child: Center(
                child: Text(
                  widget.actionLabel!,
                  style: tokens.typography.body2.copyWith(
                    color: tokens.colors.buttonSecondaryLabel,
                    fontSize: 14,
                    height: 24 / 14,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TooltipArrowPainter extends CustomPainter {
  const _TooltipArrowPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_TooltipArrowPainter oldDelegate) =>
      oldDelegate.color != color;
}
