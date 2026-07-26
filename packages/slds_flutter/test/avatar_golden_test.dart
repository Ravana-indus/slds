import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('Avatar preserves the frozen Figma size/type matrix',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(239, 306));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final figmaImage = FileImage(File('test/assets/avatar-figma-source.png'));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: RepaintBoundary(
            key: const Key('figma-avatar'),
            child: ColoredBox(
              color: const Color(0xfffafafb),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final size in SldsAvatarSize.values)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 56,
                              child: Align(
                                alignment: Alignment.topCenter,
                                child: SldsAvatar(
                                  size: size,
                                  variant: SldsAvatarVariant.image,
                                  image: figmaImage,
                                ),
                              ),
                            ),
                            const SizedBox(width: 20),
                            SizedBox(
                              width: 56,
                              child: Align(
                                alignment: Alignment.topCenter,
                                child: SldsAvatar(
                                  size: size,
                                  variant: SldsAvatarVariant.text,
                                  initials: 'LK',
                                ),
                              ),
                            ),
                            const SizedBox(width: 24),
                            SizedBox(
                              width: 56,
                              child: Align(
                                alignment: Alignment.topCenter,
                                child: SldsAvatar(
                                  size: size,
                                  variant: SldsAvatarVariant.icon,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ));
    await expectLater(find.byKey(const Key('figma-avatar')),
        matchesGoldenFile('goldens/avatar_matrix.png'));
  });
}
