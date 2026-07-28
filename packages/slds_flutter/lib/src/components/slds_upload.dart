import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma states for [SldsUpload], matching node `543:5715`.
enum SldsUploadState { defaultState, uploading, success, failed }

/// A file-upload presentation and status control.
///
/// File picking, storage, and transfer are owned by the application: invoke
/// [onSelectRequested] to open its picker, then render progress or outcome by
/// setting [state], [fileName], and [statusText]. This keeps the design-system
/// package platform-neutral while preserving the Figma status contracts.
class SldsUpload extends StatelessWidget {
  /// Creates an SLDS upload control.
  const SldsUpload({
    super.key,
    required this.label,
    required this.uploadActionLabel,
    required this.onSelectRequested,
    this.supportingText,
    this.fileName,
    this.statusText,
    this.state = SldsUploadState.defaultState,
    this.onRemove,
    this.removeSemanticLabel,
    this.semanticLabel,
    this.required = true,
    this.width,
  });

  /// Visible field label.
  final String label;

  /// Localized underlined action text used by the default state.
  final String uploadActionLabel;

  /// Called to let the consuming application open a file picker.
  final VoidCallback? onSelectRequested;

  /// Localized supported-file guidance for the default state.
  final String? supportingText;

  /// Selected file name for uploading, success, or failure states.
  final String? fileName;

  /// Localized progress, success, or error text.
  final String? statusText;

  /// Figma visual state.
  final SldsUploadState state;

  /// Called when the consumer should remove the current file.
  final VoidCallback? onRemove;

  /// Accessible name for the remove control.
  final String? removeSemanticLabel;

  /// Optional screen-reader name for the complete upload control.
  final String? semanticLabel;

  /// Whether the field label shows the required marker.
  final bool required;

  /// Preferred width, clamped to its parent.
  final double? width;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final colors = tokens.colors;
    final dimensions = tokens.dimensions;
    final failed = state == SldsUploadState.failed;
    final statusColor = failed ? colors.error : colors.textSecondary;
    final statusIcon = failed ? Icons.close : Icons.check;
    final statusBackground =
        failed ? colors.badgeErrorBackground : colors.badgeSuccessBackground;

    return LayoutBuilder(
      builder: (context, constraints) {
        const referenceWidth = 361.0;
        final desired = width ?? referenceWidth;
        final resolvedWidth = constraints.hasBoundedWidth
            ? desired.clamp(0.0, constraints.maxWidth).toDouble()
            : desired;
        return Semantics(
          label: semanticLabel ??
              [label, fileName, statusText].nonNulls.join(', '),
          liveRegion: state != SldsUploadState.defaultState,
          child: SizedBox(
            width: resolvedWidth,
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    Flexible(
                        child: Text(label,
                            style: tokens.typography.body1
                                .copyWith(color: colors.inputLabel))),
                    if (required)
                      Text('*',
                          style: tokens.typography.body1
                              .copyWith(color: colors.inputBorderError)),
                  ]),
                  SizedBox(height: dimensions.space4),
                  Container(
                    // Figma uses a 64px default surface and a 58px status
                    // surface; the 20px label and 4px separation live outside.
                    // A 1px border plus 7px padding preserves the source 8px
                    // visual inset while keeping those dimensions outer sizes.
                    height: state == SldsUploadState.defaultState ? 64 : 58,
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: colors.surfacePage,
                      border: Border.all(color: colors.inputBorderDefault),
                      borderRadius: BorderRadius.circular(dimensions.radius3xl),
                    ),
                    child: switch (state) {
                      SldsUploadState.defaultState => Row(children: [
                          _UploadButton(onPressed: onSelectRequested),
                          const SizedBox(width: 12),
                          Expanded(
                            child: SizedBox(
                              height: 48,
                              child: Stack(
                                children: [
                                  SizedBox(
                                    height: 24,
                                    child: Semantics(
                                      button: true,
                                      child: InkWell(
                                        onTap: onSelectRequested,
                                        child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(uploadActionLabel,
                                              style: tokens.typography.body1
                                                  .copyWith(
                                                color: colors.textSecondary,
                                                decoration:
                                                    TextDecoration.underline,
                                              )),
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (supportingText != null)
                                    Positioned(
                                      top: 30,
                                      left: 0,
                                      right: 0,
                                      child: Text(supportingText!,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: tokens.typography.caption1
                                              .copyWith(
                                                  color: colors.textSecondary)),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ]),
                      SldsUploadState.uploading => Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                                width: 24,
                                height: 24,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2)),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _FileDetails(
                                  fileName: fileName,
                                  statusText: statusText,
                                  statusColor: colors.textSecondary),
                            ),
                          ],
                        ),
                      SldsUploadState.success || SldsUploadState.failed => Row(
                          children: [
                            Expanded(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                        color: statusBackground,
                                        shape: BoxShape.circle),
                                    child: Icon(statusIcon,
                                        size: 16, color: statusColor),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _FileDetails(
                                        fileName: fileName,
                                        statusText: statusText,
                                        statusColor: statusColor),
                                  ),
                                ],
                              ),
                            ),
                            if (onRemove != null)
                              Semantics(
                                container: true,
                                excludeSemantics: true,
                                button: true,
                                label: removeSemanticLabel,
                                child: IconButton(
                                  onPressed: onRemove,
                                  icon: const Icon(Icons.close),
                                  iconSize: 20,
                                  constraints: const BoxConstraints.tightFor(
                                      width: 36, height: 36),
                                  padding: EdgeInsets.zero,
                                ),
                              ),
                          ],
                        ),
                    },
                  ),
                ]),
          ),
        );
      },
    );
  }
}

class _UploadButton extends StatelessWidget {
  const _UploadButton({required this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => IconButton(
        onPressed: onPressed,
        icon: const Icon(Icons.file_upload_outlined),
        iconSize: 24,
        constraints: const BoxConstraints.tightFor(width: 48, height: 48),
        style: IconButton.styleFrom(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          side: BorderSide(
              color: context.slds.colors.buttonSecondaryBorder, width: 2),
          backgroundColor: context.slds.colors.buttonSecondaryBackground,
        ),
      );
}

class _FileDetails extends StatelessWidget {
  const _FileDetails({
    required this.fileName,
    required this.statusText,
    required this.statusColor,
  });

  final String? fileName;
  final String? statusText;
  final Color statusColor;

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (fileName != null)
            Text(fileName!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.slds.typography.body1),
          if (statusText != null) ...[
            const SizedBox(height: 6),
            Text(statusText!,
                style: context.slds.typography.caption1
                    .copyWith(color: statusColor)),
          ],
        ],
      );
}
