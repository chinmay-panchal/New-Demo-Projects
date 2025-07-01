import 'package:flutter/material.dart';

class YoloObjectPainter extends CustomPainter {
  final List<Map<String, dynamic>> results;
  final Size imageSize;
  final Size screenSize;

  YoloObjectPainter({
    required this.results,
    required this.imageSize,
    required this.screenSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // ✅ Background Debug Overlay
    canvas.drawRect(
      Rect.fromLTWH(0, 0, screenSize.width, screenSize.height),
      Paint()..color = Colors.blue.withOpacity(0.05),
    );

    // ✅ Grid for Reference
    _drawGrid(canvas, size);

    final Paint boxPaint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = Colors.greenAccent;

    final Paint bgPaint = Paint()..color = Colors.black.withOpacity(0.5);

    // Static Debug Box
    // canvas.drawRect(
    //   Rect.fromLTWH(50, 50, 100, 100),
    //   Paint()..color = Colors.red,
    // );

    // ✅ Log image and screen size info
    print("🖼️ ImageSize: $imageSize | 📱 ScreenSize: $screenSize");

    final previewW = imageSize.height;
    final previewH = imageSize.width;

    final scaleX = screenSize.width / previewW;
    final scaleY = screenSize.height / previewH;

    print("📐 ScaleX: $scaleX, ScaleY: $scaleY");

    for (final result in results) {
      print("triggered");

      final box = result['box']; // [x1, y1, x2, y2, confidence]
      final tag = result['tag'];
      final confidence = (box[4] * 100).toStringAsFixed(1);

      final left = box[0] * scaleX;
      final top = box[1] * scaleY;
      final right = box[2] * scaleX;
      final bottom = box[3] * scaleY;

      print("📦 Raw box: $box");
      print(
        "👉 Scaled box: left=$left, top=$top, right=$right, bottom=$bottom",
      );

      // ⛔ Skip if box is zero-size or invalid
      if (left == right || top == bottom) {
        print("⚠️ Skipping zero-size box, drawing yellow dot.");
        canvas.drawCircle(
          Offset(left, top),
          10,
          Paint()..color = Colors.yellow,
        );
        continue;
      }

      if ([left, top, right, bottom].any((v) => v.isNaN)) {
        print("🚫 Skipping NaN box: $box");
        continue;
      }

      final rect = Rect.fromLTRB(left, top, right, bottom);
      canvas.drawRect(rect, boxPaint);

      final labelText = "$tag $confidence%";
      final textSpan = TextSpan(
        text: labelText,
        style: const TextStyle(color: Colors.white, fontSize: 14),
      );

      final tp = TextPainter(text: textSpan, textDirection: TextDirection.ltr);
      tp.layout();

      final offset = Offset(left, top - tp.height);
      canvas.drawRect(offset & tp.size, bgPaint);
      tp.paint(canvas, offset);

      print("🖊 Drawing: $tag at [$left, $top, $right, $bottom]");
    }
  }

  void _drawGrid(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = Colors.grey.withOpacity(0.3)
          ..strokeWidth = 1;

    for (double i = 0; i < size.width; i += 50) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double j = 0; j < size.height; j += 50) {
      canvas.drawLine(Offset(0, j), Offset(size.width, j), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
