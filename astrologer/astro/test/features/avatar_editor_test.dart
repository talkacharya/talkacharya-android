import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:astro/src/core/l10n/l10n.dart';
import 'package:astro/src/features/profile/presentation/view/avatar_editor_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('the eraser exports transparent pixels in the 512px avatar', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(480, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final source = (await tester.runAsync(() async {
      final recorder = ui.PictureRecorder();
      ui.Canvas(recorder).drawColor(Colors.red, ui.BlendMode.src);
      final picture = recorder.endRecording();
      try {
        return await picture.toImage(64, 64);
      } finally {
        picture.dispose();
      }
    }))!;
    addTearDown(source.dispose);

    final exported = Completer<Uint8List?>();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              final bytes = await Navigator.of(context).push<Uint8List>(
                MaterialPageRoute(
                  builder: (_) => AvatarEditorPage(image: source),
                ),
              );
              exported.complete(bytes);
            },
            child: const Text('Open editor'),
          ),
        ),
      ),
    );
    await tester.runAsync(() => tester.tap(find.text('Open editor')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Erase background'));
    await tester.tap(find.text('Erase background'));
    await tester.pumpAndSettle();
    await tester.tapAt(tester.getCenter(find.byType(ClipOval).first));
    await tester.pump();

    await tester.ensureVisible(find.text('Save'));
    await tester.pumpAndSettle();
    await tester.runAsync(() => tester.tap(find.text('Save')));
    for (var attempt = 0; attempt < 50 && !exported.isCompleted; attempt++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 20));
    }
    await tester.pumpAndSettle();
    expect(exported.isCompleted, isTrue);
    final bytes = await exported.future;
    expect(bytes, isNotNull);

    await tester.runAsync(() async {
      final codec = await ui.instantiateImageCodec(bytes!);
      try {
        final frame = await codec.getNextFrame();
        try {
          expect(frame.image.width, 512);
          expect(frame.image.height, 512);
          final rgba = (await frame.image.toByteData())!;
          expect(rgba.getUint8((256 * 512 + 256) * 4 + 3), 0);
          expect(rgba.getUint8((64 * 512 + 64) * 4 + 3), 255);
        } finally {
          frame.image.dispose();
        }
      } finally {
        codec.dispose();
      }
    });
  });
}
