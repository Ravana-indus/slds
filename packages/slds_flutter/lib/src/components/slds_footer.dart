import 'package:flutter/material.dart';
import '../theme/slds_theme.dart';

/// Figma Footer layouts from component set `1052:36390`.
enum SldsFooterType { desktop, mobileExpanded, mobile }

/// Caller-owned Footer link group.
class SldsFooterGroup {
  const SldsFooterGroup(
      {required this.title, required this.links, this.expanded = true});
  final String title;
  final List<Widget> links;
  final bool expanded;
}

/// Figma-backed Footer. All identity, copy, social icons, and links are app-owned.
class SldsFooter extends StatelessWidget {
  const SldsFooter(
      {super.key,
      required this.type,
      required this.logo,
      required this.title,
      required this.description,
      required this.groups,
      required this.copyright,
      this.socialActions = const []});
  final SldsFooterType type;
  final Widget logo;
  final String title, description, copyright;
  final List<SldsFooterGroup> groups;
  final List<Widget> socialActions;
  @override
  Widget build(BuildContext context) {
    final t = context.slds;
    final mobile = type != SldsFooterType.desktop;
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: mobile ? t.dimensions.space24 : 112,
          vertical: mobile ? t.dimensions.space24 : 64),
      decoration: BoxDecoration(color: t.colors.buttonPrimaryBackground),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        mobile
            ? _identity(context)
            : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: _identity(context)),
                Wrap(spacing: t.dimensions.space16, children: socialActions)
              ]),
        SizedBox(height: t.dimensions.space40),
        Divider(color: t.colors.textPrimary),
        SizedBox(height: t.dimensions.space24),
        mobile
            ? Column(children: [
                for (final group in groups) _mobileGroup(context, group)
              ])
            : Wrap(spacing: 80, runSpacing: t.dimensions.space24, children: [
                for (final group in groups) _expandedGroup(context, group)
              ]),
        SizedBox(height: 28),
        Divider(color: t.colors.textPrimary),
        SizedBox(height: t.dimensions.space16),
        if (mobile)
          Wrap(spacing: t.dimensions.space16, children: socialActions),
        Align(
            alignment: Alignment.centerRight,
            child: Text(copyright, style: t.typography.body1)),
      ]),
    );
  }

  Widget _identity(BuildContext context) {
    final t = context.slds;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        SizedBox(
            width: type == SldsFooterType.desktop ? 60 : 40,
            height: type == SldsFooterType.desktop ? 60 : 40,
            child: Center(child: logo)),
        SizedBox(width: t.dimensions.space16),
        Expanded(
            child: Text(title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: (type == SldsFooterType.desktop
                        ? t.typography.display2
                        : t.typography.heading3)
                    .copyWith(color: t.colors.textPrimary)))
      ]),
      SizedBox(height: t.dimensions.space8),
      Text(description,
          style: t.typography.body1.copyWith(color: t.colors.textPrimary))
    ]);
  }

  Widget _expandedGroup(BuildContext c, SldsFooterGroup g) {
    final t = c.slds;
    return SizedBox(
        width: 180,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(g.title, style: t.typography.heading4),
          SizedBox(height: t.dimensions.space16),
          ...g.links
        ]));
  }

  Widget _mobileGroup(BuildContext c, SldsFooterGroup g) {
    final t = c.slds;
    final expand = type == SldsFooterType.mobileExpanded || g.expanded;
    return Padding(
        padding: EdgeInsets.only(bottom: t.dimensions.space24),
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Expanded(child: Text(g.title, style: t.typography.heading4)),
            Icon(expand ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down)
          ]),
          if (expand) ...[SizedBox(height: t.dimensions.space16), ...g.links]
        ]));
  }
}
