import 'package:flutter/material.dart';

import '../../theme.dart';

/// Bileklik amblemi: zümrüt kare üstünde beyaz nabız çizgisi. Uygulama
/// simgesi (Android, iOS), sitenin favicon'u ve giriş ekranı aynı çizimi
/// kullanır; renkler enerji kristaliyle ([HomeSky.gemLight] ...) aynıdır.
/// Resim dosyası yok, kodla çizilir.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox.square(
      dimension: size,
      child: const CustomPaint(painter: BrandMarkPainter()),
    ),
  );
}

/// Amblem çizimi; simge dosyaları da bundan üretilir
/// (`test/ekran_amblem_test.dart`).
class BrandMarkPainter extends CustomPainter {
  const BrandMarkPainter({this.rounded = true});

  /// Köşeler yuvarlak mı. iOS simgesi kare verilir, köşeyi sistem keser.
  final bool rounded;

  // 64 x 64 birimlik çizim alanında nabız çizgisi (favicon.svg ile aynı).
  static final Path _pulse = Path()
    ..moveTo(8, 32)
    ..lineTo(19, 32)
    ..lineTo(24, 19)
    ..lineTo(34, 45)
    ..lineTo(39, 32)
    ..lineTo(56, 32);

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..save()
      ..scale(size.width / 64);
    const rect = Rect.fromLTWH(0, 0, 64, 64);
    final fill = Paint()
      ..shader = const RadialGradient(
        center: Alignment(-0.4, -0.5),
        radius: 0.9 * 1.42,
        colors: [HomeSky.gemLight, HomeSky.gem, HomeSky.gemDark],
        stops: [0, 0.55, 1],
      ).createShader(rect);
    if (rounded) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(16)),
        fill,
      );
    } else {
      canvas.drawRect(rect, fill);
    }
    canvas
      ..drawPath(
        _pulse,
        Paint()
          ..color = HomeSky.snow
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(BrandMarkPainter old) => old.rounded != rounded;
}
