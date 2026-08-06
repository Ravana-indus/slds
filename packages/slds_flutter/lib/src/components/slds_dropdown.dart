import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// The visual states supplied by the SLDS Dropdown Figma component set.
///
/// `filling` maps to Figma's `State=Filling`; `selectedOpen` maps to
/// `State=Variant3`. They are intended for documentation and visual tests.
enum SldsDropdownVisualState { defaultState, filling, selectedOpen }

/// An option displayed by [SldsDropdown].
class SldsDropdownItem<T> {
  /// Creates a dropdown item.
  const SldsDropdownItem({required this.value, required this.label});

  /// Application value represented by this option.
  final T value;

  /// Localized, user-visible option name.
  final String label;
}

/// Figma-backed, searchable SLDS dropdown.
///
/// The component uses an overlay for interactive menus so a dropdown inside a
/// scrolling layout is never clipped. [visualState] renders the Figma open
/// states inline solely for catalog and golden-reference capture.
class SldsDropdown<T> extends StatefulWidget {
  /// Creates an SLDS dropdown.
  const SldsDropdown({
    super.key,
    required this.label,
    required this.items,
    this.value,
    this.onChanged,
    this.placeholder,
    this.searchPlaceholder,
    this.fillingText,
    this.helperText,
    this.required = false,
    this.semanticLabel,
    this.visualState = SldsDropdownVisualState.defaultState,
    this.width,
    @Deprecated('Use visualState and onChanged instead.') this.state,
  });

  /// Field label.
  final String label;

  /// Localized selectable options.
  final List<SldsDropdownItem<T>> items;

  /// Currently selected value.
  final T? value;

  /// Called when an option is selected. Null disables the control.
  final ValueChanged<T?>? onChanged;

  /// Placeholder displayed without a selection.
  final String? placeholder;

  /// Search-field placeholder displayed in the open menu.
  final String? searchPlaceholder;

  /// Localized temporary value for Figma's `Filling` visual state.
  final String? fillingText;

  /// Supporting text below the control.
  final String? helperText;

  /// Whether to append the required indicator to [label].
  final bool required;

  /// Accessible control name; defaults to [label].
  final String? semanticLabel;

  /// Typed Figma visual state for documentation and visual tests.
  final SldsDropdownVisualState visualState;

  /// Optional layout constraint. The parent always remains the final bound.
  final double? width;

  /// Legacy generic state retained only during the Alpha migration.
  final SldsComponentState? state;

  @override
  State<SldsDropdown<T>> createState() => _SldsDropdownState<T>();
}

class _SldsDropdownState<T> extends State<SldsDropdown<T>> {
  final _layerLink = LayerLink();
  final _searchController = TextEditingController();
  OverlayEntry? _overlayEntry;
  var _focused = false;
  var _menuWidth = 0.0;

  bool get _legacyDisabled => widget.state == SldsComponentState.disabled;
  bool get _enabled => widget.onChanged != null && !_legacyDisabled;
  bool get _forcedOpen =>
      widget.visualState != SldsDropdownVisualState.defaultState;

  @override
  void dispose() {
    _removeOverlay();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final dimensions = tokens.dimensions;
    return LayoutBuilder(
      builder: (context, constraints) {
        final available = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : dimensions.inputWidth;
        final desired = widget.width ?? dimensions.inputWidth;
        final controlWidth = desired.clamp(0.0, available).toDouble();
        _menuWidth = controlWidth;
        return SizedBox(
          width: controlWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _label(context),
              SizedBox(height: dimensions.space4),
              CompositedTransformTarget(
                link: _layerLink,
                child: _control(context),
              ),
              if (widget.helperText != null) ...[
                SizedBox(height: dimensions.space6),
                Text(
                  widget.helperText!,
                  locale: Localizations.maybeLocaleOf(context),
                  style: tokens.typography.caption1.copyWith(
                    color: tokens.colors.inputHelper,
                  ),
                ),
              ],
              if (_forcedOpen) ...[
                SizedBox(height: dimensions.space6),
                _menu(context, forced: true),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _label(BuildContext context) {
    final tokens = context.slds;
    return Row(
      children: [
        Flexible(
          child: Text(
            widget.label,
            locale: Localizations.maybeLocaleOf(context),
            style: tokens.typography.fieldLabel.copyWith(
              color: _enabled
                  ? tokens.colors.inputLabel
                  : tokens.colors.disabledForeground,
            ),
          ),
        ),
        if (widget.required)
          Text(
            '*',
            style: tokens.typography.fieldLabel.copyWith(
              color: tokens.colors.error,
            ),
          ),
      ],
    );
  }

  Widget _control(BuildContext context) {
    final tokens = context.slds;
    final colors = tokens.colors;
    final dimensions = tokens.dimensions;
    final selected = _selectedLabel();
    final displayText = widget.visualState == SldsDropdownVisualState.filling
        ? widget.fillingText ?? selected ?? widget.placeholder ?? ''
        : selected ?? widget.placeholder ?? '';
    return FocusableActionDetector(
      enabled: _enabled,
      onShowFocusHighlight: (value) => setState(() => _focused = value),
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            _toggleOverlay();
            return null;
          },
        ),
      },
      child: Semantics(
        button: true,
        enabled: _enabled,
        label: widget.semanticLabel ?? widget.label,
        value: selected,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _enabled ? _toggleOverlay : null,
          child: AnimatedContainer(
            duration: tokens.motion.fast,
            height: MediaQuery.textScalerOf(context)
                .scale(dimensions.inputHeight),
            padding: EdgeInsets.symmetric(horizontal: dimensions.space8),
            decoration: BoxDecoration(
              color: _enabled ? colors.surfaceCard : colors.disabledBackground,
              // Figma's Dropdown trigger uses a 1.6px border in both its
              // default and disabled states (node 543:6440/543:6445),
              // unlike Text Input's 1px default border.
              border: Border.all(
                color: _enabled
                    ? colors.inputBorderDefault
                    : colors.inputBorderDisabled,
                width: dimensions.inputDisabledBorderWidth,
              ),
              borderRadius: BorderRadius.circular(dimensions.radius2xl),
              boxShadow: _focused ? sldsFocusRing(tokens) : null,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: dimensions.space8),
                    child: Text(
                      displayText,
                      locale: Localizations.maybeLocaleOf(context),
                      overflow: TextOverflow.ellipsis,
                      style: tokens.typography.body1.copyWith(
                        color: !_enabled
                            ? colors.disabledForeground
                            : selected == null &&
                                    widget.visualState !=
                                        SldsDropdownVisualState.filling
                                ? colors.inputPlaceholder
                                : colors.textPrimary,
                      ),
                    ),
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down,
                  color:
                      _enabled ? colors.textPrimary : colors.disabledForeground,
                  size: dimensions.iconSizeMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _menu(BuildContext context, {required bool forced}) {
    final tokens = context.slds;
    final dimensions = tokens.dimensions;
    final forcedSelected =
        widget.visualState == SldsDropdownVisualState.selectedOpen;
    final visualSelection =
        forcedSelected ? _figmaColomboValue() : widget.value;
    final visible = forced ? widget.items : _filteredItems;
    return Material(
      color: Colors.transparent,
      child: Container(
        width: _menuWidth,
        padding: EdgeInsets.symmetric(vertical: dimensions.space8),
        decoration: BoxDecoration(
          color: tokens.colors.surfacePage,
          border: Border.all(color: tokens.colors.cardBorder),
          borderRadius: BorderRadius.circular(dimensions.radius3xl),
          boxShadow: [
            BoxShadow(
              color: tokens.colors.shadowColor
                  .withAlpha(dimensions.elevationAlpha),
              blurRadius: dimensions.elevationBlur,
              offset: Offset(0, dimensions.elevationOffsetY),
              spreadRadius: dimensions.elevationSpread,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: dimensions.space8),
              child: _searchField(context, readOnly: forced),
            ),
            SizedBox(height: dimensions.space4),
            for (final item in visible)
              _option(context, item, selected: item.value == visualSelection),
          ],
        ),
      ),
    );
  }

  Widget _searchField(BuildContext context, {required bool readOnly}) {
    final tokens = context.slds;
    final dimensions = tokens.dimensions;
    return SizedBox(
      height: MediaQuery.textScalerOf(context).scale(44),
      child: TextField(
        controller: _searchController,
        readOnly: readOnly,
        onChanged: readOnly ? null : (_) => _refreshOverlay(),
        cursorColor: tokens.colors.textPrimary,
        decoration: InputDecoration(
          hintText: widget.searchPlaceholder,
          hintStyle: tokens.typography.body1
              .copyWith(color: tokens.colors.inputPlaceholder),
          filled: true,
          fillColor: tokens.colors.surfacePage,
          prefixIcon: Icon(Icons.search,
              size: dimensions.iconSizeMedium,
              color: tokens.colors.inputIcon),
          contentPadding: EdgeInsets.symmetric(
              horizontal: dimensions.space12, vertical: dimensions.space12),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(dimensions.radius2xl),
            borderSide: BorderSide(
                color: tokens.colors.cardBorder,
                width: dimensions.emphasizedBorderWidth),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(dimensions.radius2xl),
            borderSide: BorderSide(
                color: tokens.colors.inputBorderFocused,
                width: dimensions.emphasizedBorderWidth),
          ),
        ),
        style:
            tokens.typography.body1.copyWith(color: tokens.colors.textPrimary),
      ),
    );
  }

  Widget _option(BuildContext context, SldsDropdownItem<T> item,
      {required bool selected}) {
    final tokens = context.slds;
    final dimensions = tokens.dimensions;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: dimensions.space8),
      child: InkWell(
        onTap: _enabled
            ? () {
                widget.onChanged?.call(item.value);
                _removeOverlay();
              }
            : null,
        borderRadius: BorderRadius.circular(dimensions.radiusXl),
        child: Container(
          width: double.infinity,
          height: MediaQuery.textScalerOf(context).scale(38),
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.symmetric(horizontal: dimensions.space12),
          decoration: BoxDecoration(
            // Figma's highlighted dropdown item uses the raised grey surface.
            color: selected
                ? tokens.colors.surfaceRaised
                : tokens.colors.surfacePage,
            borderRadius: BorderRadius.circular(dimensions.radiusXl),
          ),
          child: Text(
            item.label,
            locale: Localizations.maybeLocaleOf(context),
            style: tokens.typography.body2
                .copyWith(color: tokens.colors.textPrimary),
          ),
        ),
      ),
    );
  }

  List<SldsDropdownItem<T>> get _filteredItems {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) return widget.items;
    return widget.items
        .where((item) => item.label.toLowerCase().contains(query))
        .toList(growable: false);
  }

  String? _selectedLabel() {
    final value = widget.visualState == SldsDropdownVisualState.selectedOpen
        ? _figmaColomboValue() ?? widget.value
        : widget.value;
    for (final item in widget.items) {
      if (item.value == value) return item.label;
    }
    return null;
  }

  T? _figmaColomboValue() {
    for (final item in widget.items) {
      if (item.label == 'Colombo') return item.value;
    }
    return null;
  }

  void _toggleOverlay() {
    if (!_enabled || _forcedOpen) return;
    if (_overlayEntry == null) {
      _overlayEntry = OverlayEntry(
        builder: (context) => CompositedTransformFollower(
          link: _layerLink,
          targetAnchor: Alignment.bottomLeft,
          followerAnchor: Alignment.topLeft,
          offset: Offset(0, context.slds.dimensions.space6),
          child: _menu(context, forced: false),
        ),
      );
      Overlay.of(context, rootOverlay: true).insert(_overlayEntry!);
    } else {
      _removeOverlay();
    }
  }

  void _refreshOverlay() => _overlayEntry?.markNeedsBuild();

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}
