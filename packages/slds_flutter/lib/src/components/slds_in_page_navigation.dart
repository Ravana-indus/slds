import 'package:flutter/material.dart';
import '../theme/slds_theme.dart';

enum SldsInPageNavigationLevel { one, two, three, four }

enum SldsInPageNavigationState {
  defaultState,
  hover,
  focus,
  selected,
  disabled
}

/// A Figma-backed In-Page Navigation item from component set `1342:7368`.
class SldsInPageNavigation extends StatelessWidget {
  const SldsInPageNavigation(
      {super.key,
      required this.label,
      required this.level,
      this.number,
      this.state = SldsInPageNavigationState.defaultState,
      this.onPressed,
      this.trailing});
  final String label;
  final String? number;
  final SldsInPageNavigationLevel level;
  final SldsInPageNavigationState state;
  final VoidCallback? onPressed;
  final Widget? trailing;
  @override
  Widget build(BuildContext context) {
    final t = context.slds;
    final disabled = state == SldsInPageNavigationState.disabled;
    final selected = state == SldsInPageNavigationState.selected;
    final inset = switch (level) {
      SldsInPageNavigationLevel.one => 16.0,
      SldsInPageNavigationLevel.two => 40.0,
      SldsInPageNavigationLevel.three => 60.0,
      SldsInPageNavigationLevel.four => 80.0
    };
    final bg = state == SldsInPageNavigationState.hover
        ? (level == SldsInPageNavigationLevel.one
            ? t.colors.buttonPrimaryHover
            : t.colors.buttonGhostHover)
        : selected && level == SldsInPageNavigationLevel.one
            ? t.colors.buttonPrimaryBackground
            : Colors.transparent;
    final text = disabled
        ? t.colors.disabledForeground
        : selected && level != SldsInPageNavigationLevel.one
            ? t.colors.buttonPrimaryBackground
            : t.colors.textSecondary;
    final hasDivider = level == SldsInPageNavigationLevel.two &&
        state != SldsInPageNavigationState.defaultState;
    final height = switch (level) {
      SldsInPageNavigationLevel.one => 60.0,
      SldsInPageNavigationLevel.two => hasDivider ? 46.0 : 38.0,
      SldsInPageNavigationLevel.three =>
        state == SldsInPageNavigationState.defaultState ? 38.0 : 36.0,
      SldsInPageNavigationLevel.four => 24.0,
    };
    final verticalPadding = switch (level) {
      SldsInPageNavigationLevel.one => 16.0,
      SldsInPageNavigationLevel.four => 4.0,
      SldsInPageNavigationLevel.three =>
        state == SldsInPageNavigationState.defaultState ? 8.0 : 7.0,
      SldsInPageNavigationLevel.two => 8.0,
    };
    final labelStyle = (level == SldsInPageNavigationLevel.one
            ? t.typography.desktopTitle1
            : level == SldsInPageNavigationLevel.four
                ? t.typography.caption1
                : t.typography.body2)
        .copyWith(color: text);
    final itemContent = Row(children: [
      if (number != null) ...[
        SizedBox(
          width: 40,
          child: Text(number!, style: t.typography.body2.copyWith(color: text)),
        ),
        const SizedBox(width: 10)
      ],
      if (level == SldsInPageNavigationLevel.four && trailing != null) ...[
        SizedBox.square(
          dimension: 16,
          child: FittedBox(fit: BoxFit.contain, child: trailing!),
        ),
        const SizedBox(width: 10)
      ],
      Expanded(
        child: Text(
          label,
          textAlign: level == SldsInPageNavigationLevel.one
              ? TextAlign.center
              : TextAlign.start,
          style: labelStyle,
        ),
      ),
    ]);
    return Align(
        alignment: Alignment.topLeft,
        child: Semantics(
            button: true,
            enabled: !disabled,
            label: label,
            child: InkWell(
                onTap: disabled ? null : onPressed,
                child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 368),
                    child: SizedBox(
                        height: height,
                        width: double.infinity,
                        child: Container(
                            padding: EdgeInsets.fromLTRB(
                                level == SldsInPageNavigationLevel.one
                                    ? 20
                                    : inset,
                                verticalPadding,
                                16,
                                hasDivider ? 0 : verticalPadding),
                            decoration: BoxDecoration(
                                color: bg,
                                border: state == SldsInPageNavigationState.focus
                                    ? Border.all(
                                        color: t.colors.buttonPrimaryHover,
                                        width: 2)
                                    : null,
                                borderRadius: BorderRadius.circular(
                                    t.dimensions.radiusXl)),
                            child: hasDivider
                                ? Stack(
                                    children: [
                                      Positioned(
                                        top: 0,
                                        left: 0,
                                        right: 0,
                                        height: 22,
                                        child: itemContent,
                                      ),
                                      Positioned(
                                        top: 30,
                                        left: 0,
                                        right: 0,
                                        child: Container(
                                          height: 1,
                                          color: t.colors.borderDefault,
                                        ),
                                      ),
                                    ],
                                  )
                                : itemContent))))));
  }
}
