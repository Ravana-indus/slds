import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Figma sizes and states',
  type: SldsOtpField,
  path: '[Input]/OTP Verification',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=515-803',
)
Widget otpFieldUseCase(BuildContext context) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final size in SldsOtpFieldSize.values) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SldsOtpField(size: size, visualState: SldsOtpFieldState.defaultState),
              const SizedBox(width: 12),
              SldsOtpField(size: size, visualState: SldsOtpFieldState.focused),
              const SizedBox(width: 12),
              SldsOtpField(size: size, visualState: SldsOtpFieldState.filled),
              const SizedBox(width: 12),
              SldsOtpField(size: size, visualState: SldsOtpFieldState.disabled),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ],
    );
