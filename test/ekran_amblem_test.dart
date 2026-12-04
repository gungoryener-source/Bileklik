import 'dart:io';
import 'dart:ui' as ui;

import 'package:bileklik/ui/widgets/cam/cam.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Uygulama simgelerini [BrandMarkPainter] ile üretir: yalnızca `AMBLEM=1`
/// ile çalışır, dosyaları depoya yazar.
///
/// ```sh
/// AMBLEM=1 flutter test test/ekran_amblem_test.dart
/// # iOS simgesi saydamlık taşımamalı (App Store reddeder):
/// mogrify -alpha off ios/Runner/Assets.xcassets/AppIcon.appiconset/*.png
/// ```
final _enabled = Platform.environment['AMBLEM'] == '1';

Future<void> _write(String path, int size, {required bool rounded}) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  BrandMarkPainter(rounded: rounded)
      .paint(canvas, Size(size.toDouble(), size.toDouble()));
  final image = await recorder.endRecording().toImage(size, size);
  final png = await image.toByteData(format: ui.ImageByteFormat.png);
  await File(path).writeAsBytes(png!.buffer.asUint8List());
}

void main() {
  testWidgets('uygulama simgeleri', skip: !_enabled, (tester) async {
    await tester.runAsync(() async {
      // Android: yuvarlak köşeli kare.
      const android = {
        'mdpi': 48,
        'hdpi': 72,
        'xhdpi': 96,
        'xxhdpi': 144,
        'xxxhdpi': 192,
      };
      for (final MapEntry(key: dpi, value: size) in android.entries) {
        await _write(
          'android/app/src/main/res/mipmap-$dpi/ic_launcher.png',
          size,
          rounded: true,
        );
      }
      // iOS: köşeleri sistem keser; kare ve saydamsız.
      final dir = Directory('ios/Runner/Assets.xcassets/AppIcon.appiconset');
      for (final f in dir.listSync().whereType<File>()) {
        final m = RegExp(r'Icon-App-([\d.]+)x[\d.]+@(\d)x\.png$')
            .firstMatch(f.path);
        if (m == null) continue;
        final size = (double.parse(m[1]!) * int.parse(m[2]!)).round();
        await _write(f.path, size, rounded: false);
      }
      // Web demosu: tarayıcı sekmesi.
      await _write('web/favicon.png', 64, rounded: true);
    });
  });
}
