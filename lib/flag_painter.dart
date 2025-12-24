import 'dart:math';

import 'package:flutter/material.dart';

class FlagPainter extends CustomPainter {
  final double t;
  FlagPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    const waveHeight = 12.0;
    const waveLength = 120.0;

    Path createWavyPath(double top, double bottom, Color color) {
      final path = Path();
      for (double x = 0; x <= size.width; x++) {
        double dx = x;
        double dy = sin((x / waveLength * 2 * pi) + (t * 2 * pi)) * waveHeight;

        if (x == 0) {
          path.moveTo(dx, top + dy);
        } else {
          path.lineTo(dx, top + dy);
        }
      }

      for (double x = size.width; x >= 0; x--) {
        double dx = x;
        double dy = sin((x / waveLength * 2 * pi) + (t * 2 * pi)) * waveHeight;
        path.lineTo(dx, bottom + dy);
      }

      path.close();

      paint.color = color;
      canvas.drawPath(path, paint);
      return path;
    }

    // Red (top half)
    createWavyPath(0, size.height / 2, Colors.red);

    // White (bottom half)
    createWavyPath(size.height / 2, size.height, Colors.white);
  }

  @override
  bool shouldRepaint(covariant FlagPainter oldDelegate) => true;
}
