import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class OrnamentalBorderPainter extends CustomPainter {
  final Color primaryColor;
  final Color secondaryColor;

  OrnamentalBorderPainter({
    this.primaryColor = AppColors.primary,
    this.secondaryColor = AppColors.secondary,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = primaryColor
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    final Paint fillPaint = Paint()
      ..color = primaryColor.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    // Top floral mandala pattern
    _drawFloralMandala(canvas, size.width / 2, 20, 30, paint);

    // Bottom auspicious symbols
    _drawAuspiciousSymbols(canvas, size.width / 2, size.height - 20, 25, paint);

    // Corner lotus motifs
    _drawLotusMotif(canvas, 20, 20, 15, paint);
    _drawLotusMotif(canvas, size.width - 20, 20, 15, paint);
    _drawLotusMotif(canvas, 20, size.height - 20, 15, paint);
    _drawLotusMotif(canvas, size.width - 20, size.height - 20, 15, paint);

    // Decorative border
    _drawDecorativeBorder(canvas, size, paint);
  }

  void _drawFloralMandala(Canvas canvas, double centerX, double centerY, double radius, Paint paint) {
    // Draw central circle
    canvas.drawCircle(Offset(centerX, centerY), radius / 3, paint);

    // Draw petals
    for (int i = 0; i < 8; i++) {
      double angle = (i * 3.14159 * 2) / 8;
      double petalX = centerX + radius * 0.7 * cos(angle);
      double petalY = centerY + radius * 0.7 * sin(angle);
      
      canvas.drawCircle(Offset(petalX, petalY), radius / 4, paint);
    }

    // Outer decorative circles
    for (int i = 0; i < 12; i++) {
      double angle = (i * 3.14159 * 2) / 12;
      double outerX = centerX + radius * cos(angle);
      double outerY = centerY + radius * sin(angle);
      
      canvas.drawCircle(Offset(outerX, outerY), 3, paint);
    }
  }

  void _drawAuspiciousSymbols(Canvas canvas, double centerX, double centerY, double size, Paint paint) {
    // Draw simple auspicious symbol pattern
    for (int i = -2; i <= 2; i++) {
      double x = centerX + i * size;
      canvas.drawCircle(Offset(x, centerY), 4, paint);
      
      // Draw small decorative elements
      canvas.drawCircle(Offset(x - 8, centerY - 8), 2, paint);
      canvas.drawCircle(Offset(x + 8, centerY - 8), 2, paint);
    }
  }

  void _drawLotusMotif(Canvas canvas, double x, double y, double size, Paint paint) {
    // Draw simplified lotus flower
    for (int i = 0; i < 6; i++) {
      double angle = (i * 3.14159 * 2) / 6;
      double petalX = x + size * 0.6 * cos(angle);
      double petalY = y + size * 0.6 * sin(angle);
      
      // Draw petal as ellipse
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(petalX, petalY),
          width: size * 0.4,
          height: size * 0.8,
        ),
        paint,
      );
    }
    
    // Center
    canvas.drawCircle(Offset(x, y), size * 0.3, paint);
  }

  void _drawDecorativeBorder(Canvas canvas, Size size, Paint paint) {
    // Draw decorative border pattern
    double dashWidth = 10;
    double dashSpace = 5;
    double borderWidth = 20;

    // Top border
    for (double x = borderWidth; x < size.width - borderWidth; x += dashWidth + dashSpace) {
      canvas.drawLine(
        Offset(x, borderWidth),
        Offset(x + dashWidth, borderWidth),
        paint,
      );
    }

    // Bottom border
    for (double x = borderWidth; x < size.width - borderWidth; x += dashWidth + dashSpace) {
      canvas.drawLine(
        Offset(x, size.height - borderWidth),
        Offset(x + dashWidth, size.height - borderWidth),
        paint,
      );
    }

    // Left border
    for (double y = borderWidth; y < size.height - borderWidth; y += dashWidth + dashSpace) {
      canvas.drawLine(
        Offset(borderWidth, y),
        Offset(borderWidth, y + dashWidth),
        paint,
      );
    }

    // Right border
    for (double y = borderWidth; y < size.height - borderWidth; y += dashWidth + dashSpace) {
      canvas.drawLine(
        Offset(size.width - borderWidth, y),
        Offset(size.width - borderWidth, y + dashWidth),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(OrnamentalBorderPainter oldDelegate) {
    return oldDelegate.primaryColor != primaryColor || 
           oldDelegate.secondaryColor != secondaryColor;
  }
}

double cos(double radians) => radians.cos();
double sin(double radians) => radians.sin();