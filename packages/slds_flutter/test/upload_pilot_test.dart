import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _host(Widget child) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: Center(child: child)),
      ),
    );

void main() {
  testWidgets('locks source state geometry and text hierarchy', (tester) async {
    for (final state in SldsUploadState.values) {
      await tester.pumpWidget(_host(SldsUpload(
        label: 'Upload',
        uploadActionLabel: 'Upload',
        supportingText: 'PDF, JPEG or PNG less than 5MB',
        fileName: 'Birth_certificate.pdf',
        statusText: state == SldsUploadState.uploading
            ? '72%'
            : state == SldsUploadState.success
                ? 'Uploaded'
                : state == SldsUploadState.failed
                    ? 'File size is too big'
                    : null,
        state: state,
        onSelectRequested: () {},
      )));
      final sourceFrame = find.descendant(
        of: find.byType(SldsUpload),
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is Column &&
              widget.crossAxisAlignment == CrossAxisAlignment.start,
        ),
      );
      expect(
        tester.getSize(sourceFrame.first),
        Size(361, state == SldsUploadState.defaultState ? 88 : 82),
      );
      final labelStyle = tester.widget<Text>(find.text('Upload').first).style!;
      expect(labelStyle.fontSize, 16);
      expect(labelStyle.height, closeTo(20 / 16, .0001));
      if (state == SldsUploadState.defaultState) {
        final support = tester
            .widget<Text>(find.text('PDF, JPEG or PNG less than 5MB'))
            .style!;
        expect(support.fontSize, 12);
        expect(support.height, closeTo(16 / 12, .0001));
      }
    }
  });

  testWidgets('renders all four Figma upload states responsively',
      (tester) async {
    for (final state in SldsUploadState.values) {
      await tester.pumpWidget(_host(SizedBox(
        width: 320,
        child: SldsUpload(
          label: 'Upload',
          uploadActionLabel: 'Upload',
          supportingText: 'PDF, JPEG or PNG less than 5MB',
          fileName: 'Birth_certificate.pdf',
          statusText: state == SldsUploadState.uploading
              ? '72%'
              : state == SldsUploadState.success
                  ? 'Uploaded'
                  : state == SldsUploadState.failed
                      ? 'File size is too big'
                      : null,
          state: state,
          onSelectRequested: () {},
        ),
      )));
      expect(tester.getSize(find.byType(SldsUpload)).width,
          lessThanOrEqualTo(320));
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('delegates picker and remove actions to the consumer',
      (tester) async {
    var selected = false;
    var removed = false;
    await tester.pumpWidget(_host(SldsUpload(
      label: 'Upload',
      uploadActionLabel: 'Select file',
      onSelectRequested: () => selected = true,
    )));
    await tester.tap(find.text('Select file'));
    expect(selected, isTrue);

    await tester.pumpWidget(_host(SldsUpload(
      label: 'Upload',
      uploadActionLabel: 'Select file',
      fileName: 'Birth_certificate.pdf',
      statusText: 'Uploaded',
      state: SldsUploadState.success,
      onSelectRequested: () {},
      onRemove: () => removed = true,
      removeSemanticLabel: 'Remove uploaded file',
    )));
    await tester.tap(find.bySemanticsLabel('Remove uploaded file'));
    expect(removed, isTrue);
  });
}
