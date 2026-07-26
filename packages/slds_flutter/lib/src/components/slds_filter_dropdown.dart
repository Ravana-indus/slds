import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';

/// Selection affordance used by Figma Filter Dropdown `1164:2067`.
enum SldsFilterDropdownSelection { multiple, single }

/// A localized option in [SldsFilterDropdown].
class SldsFilterDropdownOption<T> {
  /// Creates a filter option.
  const SldsFilterDropdownOption({
    required this.value,
    required this.label,
    this.semanticLabel,
  });

  /// Application-owned value.
  final T value;

  /// Localized visible label.
  final String label;

  /// Optional accessible label when it differs from [label].
  final String? semanticLabel;
}

/// Controlled filter menu matching Figma's checkbox and radio variants.
///
/// The 250dp reference width is a maximum, rather than a fixed layout width:
/// a narrow parent can safely constrain the component without overflow.
class SldsFilterDropdown<T> extends StatelessWidget {
  /// Creates a filter dropdown.
  const SldsFilterDropdown({
    super.key,
    required this.options,
    required this.selectedValues,
    required this.onSelectionChanged,
    required this.cancelLabel,
    required this.applyLabel,
    required this.closeSemanticLabel,
    this.selection = SldsFilterDropdownSelection.multiple,
    this.onClose,
    this.onCancel,
    this.onApply,
    this.width,
  });

  /// Localized options, in visual order.
  final List<SldsFilterDropdownOption<T>> options;

  /// Controlled selected values.
  final Set<T> selectedValues;

  /// Receives the complete next selection after an option is activated.
  final ValueChanged<Set<T>> onSelectionChanged;

  /// Localized cancel action label.
  final String cancelLabel;

  /// Localized apply action label.
  final String applyLabel;

  /// Localized accessible name for the Figma close icon.
  final String closeSemanticLabel;

  /// Checkbox or radio visual contract.
  final SldsFilterDropdownSelection selection;

  /// Invoked by the close icon.
  final VoidCallback? onClose;

  /// Invoked by the cancel action.
  final VoidCallback? onCancel;

  /// Invoked by the apply action.
  final VoidCallback? onApply;

  /// Optional width, constrained by the parent and the 250dp Figma maximum.
  final double? width;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return LayoutBuilder(
      builder: (context, constraints) {
        const referenceWidth = 250.0;
        final desired = width ?? referenceWidth;
        final resolved = constraints.hasBoundedWidth
            ? desired.clamp(0.0, constraints.maxWidth).toDouble()
            : desired;
        return Semantics(
          container: true,
          child: Material(
            color: tokens.colors.surfaceCard,
            borderRadius: BorderRadius.circular(tokens.dimensions.radius2xl),
            child: Container(
              width: resolved,
              decoration: BoxDecoration(
                border: Border.all(color: tokens.colors.inputBorderDefault),
                borderRadius:
                    BorderRadius.circular(tokens.dimensions.radius2xl),
              ),
              child: Stack(
                children: [
                  Column(mainAxisSize: MainAxisSize.min, children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        tokens.dimensions.space24,
                        tokens.dimensions.space24,
                        tokens.dimensions.space24,
                        tokens.dimensions.space16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final option in options) ...[
                            _FilterOption<T>(
                              option: option,
                              selected: selectedValues.contains(option.value),
                              selection: selection,
                              onPressed: () => _toggle(option.value),
                            ),
                            if (option != options.last)
                              SizedBox(height: tokens.dimensions.space20),
                          ],
                        ],
                      ),
                    ),
                    Divider(height: 1, color: tokens.colors.borderDefault),
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        tokens.dimensions.space32,
                        tokens.dimensions.space12,
                        tokens.dimensions.space12,
                        tokens.dimensions.space12,
                      ),
                      child: Row(children: [
                        Expanded(
                          child: _FooterButton(
                            label: cancelLabel,
                            primary: false,
                            onPressed: onCancel,
                          ),
                        ),
                        SizedBox(width: tokens.dimensions.space12),
                        Expanded(
                          child: _FooterButton(
                            label: applyLabel,
                            primary: true,
                            onPressed: onApply,
                          ),
                        ),
                      ]),
                    ),
                  ]),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: IconButton(
                      tooltip: closeSemanticLabel,
                      onPressed: onClose,
                      icon: const Icon(Icons.close),
                      iconSize: 20,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints.tightFor(
                        width: 36,
                        height: 36,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _toggle(T value) {
    final next = Set<T>.from(selectedValues);
    if (selection == SldsFilterDropdownSelection.single) {
      next
        ..clear()
        ..add(value);
    } else if (!next.add(value)) {
      next.remove(value);
    }
    onSelectionChanged(next);
  }
}

class _FilterOption<T> extends StatefulWidget {
  const _FilterOption({
    required this.option,
    required this.selected,
    required this.selection,
    required this.onPressed,
  });
  final SldsFilterDropdownOption<T> option;
  final bool selected;
  final SldsFilterDropdownSelection selection;
  final VoidCallback onPressed;

  @override
  State<_FilterOption<T>> createState() => _FilterOptionState<T>();
}

class _FilterOptionState<T> extends State<_FilterOption<T>> {
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final colors = tokens.colors;
    final controlSize = tokens.dimensions.checkboxDefault;
    return Semantics(
      checked: widget.selected,
      inMutuallyExclusiveGroup:
          widget.selection == SldsFilterDropdownSelection.single,
      label: widget.option.semanticLabel ?? widget.option.label,
      onTap: widget.onPressed,
      child: FocusableActionDetector(
        onShowFocusHighlight: (focused) => setState(() => _focused = focused),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              widget.onPressed();
              return null;
            },
          ),
        },
        child: GestureDetector(
          excludeFromSemantics: true,
          behavior: HitTestBehavior.opaque,
          onTap: widget.onPressed,
          child: Row(children: [
            Container(
              width: controlSize,
              height: controlSize,
              decoration: BoxDecoration(
                color: widget.selected
                    ? colors.buttonPrimaryBackground
                    : colors.surfacePage,
                shape: widget.selection == SldsFilterDropdownSelection.single
                    ? BoxShape.circle
                    : BoxShape.rectangle,
                border: Border.all(
                  color: widget.selected
                      ? colors.buttonPrimaryBackground
                      : colors.borderDefault,
                  width: tokens.dimensions.controlBorderWidth,
                ),
                borderRadius:
                    widget.selection == SldsFilterDropdownSelection.single
                        ? null
                        : BorderRadius.circular(tokens.dimensions.radiusMd),
                boxShadow: _focused ? sldsFocusRing(tokens) : null,
              ),
              child: widget.selected
                  ? Icon(
                      widget.selection == SldsFilterDropdownSelection.single
                          ? Icons.circle
                          : Icons.check,
                      size:
                          widget.selection == SldsFilterDropdownSelection.single
                              ? controlSize / 2
                              : controlSize - tokens.dimensions.space4,
                      color: colors.textPrimary,
                    )
                  : null,
            ),
            SizedBox(width: tokens.dimensions.space8),
            Expanded(
              child: Text(
                widget.option.label,
                locale: Localizations.maybeLocaleOf(context),
                style: tokens.typography.body1.copyWith(
                  color: colors.textPrimary,
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _FooterButton extends StatelessWidget {
  const _FooterButton({
    required this.label,
    required this.primary,
    required this.onPressed,
  });
  final String label;
  final bool primary;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return SizedBox(
      height: tokens.dimensions.buttonHeightSmall,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: primary
              ? tokens.colors.buttonPrimaryLabel
              : tokens.colors.textPrimary,
          backgroundColor: primary
              ? tokens.colors.buttonPrimaryBackground
              : Colors.transparent,
          side: BorderSide.none,
          padding: EdgeInsets.symmetric(horizontal: tokens.dimensions.space8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(tokens.dimensions.radiusXl),
          ),
        ),
        child: Text(label, style: tokens.typography.body2),
      ),
    );
  }
}
