import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaUpload =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=543-5715';

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsUpload,
  path: '[Input]/Upload',
  designLink: _figmaUpload,
)
Widget uploadInteractiveUseCase(BuildContext context) {
  final state = context.knobs.object.dropdown(
    label: 'Figma state',
    options: SldsUploadState.values,
    labelBuilder: (value) => value.name,
  );
  final status = switch (state) {
    SldsUploadState.defaultState => null,
    SldsUploadState.uploading => '72%',
    SldsUploadState.success => 'Uploaded',
    SldsUploadState.failed => 'File size is too big',
  };
  return Center(
    child: SldsUpload(
      label: 'Upload',
      uploadActionLabel: 'Upload',
      supportingText: 'PDF, JPEG or PNG less than 5MB',
      fileName: 'Birth_certificate.pdf',
      statusText: status,
      state: state,
      onSelectRequested: () {},
      onRemove:
          state == SldsUploadState.success || state == SldsUploadState.failed
          ? () {}
          : null,
      removeSemanticLabel: 'Remove uploaded file',
    ),
  );
}

@widgetbook.UseCase(
  name: 'Figma state and remove-slot matrix',
  type: SldsUpload,
  path: '[Input]/Upload',
  designLink: _figmaUpload,
)
Widget uploadMatrixUseCase(BuildContext context) => Column(
  mainAxisSize: MainAxisSize.min,
  children: [
    for (final state in SldsUploadState.values) ...[
      SldsUpload(
        label: 'Upload',
        uploadActionLabel: 'Upload',
        supportingText: 'PDF, JPEG or PNG less than 5MB',
        fileName: state == SldsUploadState.defaultState
            ? null
            : 'Birth_certificate.pdf',
        statusText: switch (state) {
          SldsUploadState.defaultState => null,
          SldsUploadState.uploading => '72%',
          SldsUploadState.success => 'Uploaded',
          SldsUploadState.failed => 'File size is too big',
        },
        state: state,
        onSelectRequested: () {},
        onRemove: state == SldsUploadState.success ? () {} : null,
        removeSemanticLabel: 'Remove uploaded file',
      ),
      const SizedBox(height: 20),
    ],
  ],
);
