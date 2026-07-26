import 'package:flutter/material.dart';
import 'slds_dialog.dart';

/// Figma Alert Dialog composition with optional left-side link action.
class SldsAlertDialog extends StatelessWidget {
  const SldsAlertDialog(
      {super.key,
      required this.title,
      required this.message,
      required this.confirmAction,
      this.declineAction,
      this.cancelAction});
  final String title;
  final String message;
  final Widget confirmAction;
  final Widget? declineAction;
  final Widget? cancelAction;
  @override
  Widget build(BuildContext context) => SldsDialog(
      title: title,
      message: message,
      primaryAction: Wrap(spacing: 8, runSpacing: 8, children: [
        if (cancelAction != null) cancelAction!,
        if (declineAction != null) declineAction!,
        confirmAction
      ]),
      secondaryAction: null);
}
