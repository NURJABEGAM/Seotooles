import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class CalendarCellPainter extends CustomPainter {
  final bool isToday;
  final bool isSpecialDay;
  final String? specialDayType;
  final bool isCurrentMonth;
  final Color backgroundColor;

  CalendarCellPainter({
    this.isToday = false,
    this.isSpecialDay = false,
    this.specialDayType,
    this.isCurrentMonth = true,
    this.backgroundColor = AppColors.background,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint backgroundPaint = Paint()
      ..color = isCurrentMonth ? backgroundColor : Colors.grey.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    final Paint borderPaint = Paint()
      ..color = isToday ? AppColors.highlight : AppColors.secondary
      ..strokeWidth = isToday ? 3.0 : 1.0
      ..style = PaintingStyle.stroke;

    final Paint shadowPaint = Paint()
      ..color = AppColors.shadow
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.0);

    // Draw shadow
    if (isToday || isSpecialDay) {
      canvas.drawShadow(
        Path()..addOval(Rect.fromCircle(center: size.center(Offset.zero), radius: size.width / 2 - 2)),
        AppColors.shadow,
        4.0,
        true,
      );
    }

    // Draw background circle with embossed effect
    Rect cellRect = Rect.fromLTWH(2, 2, size.width - 4, size.height - 4);
    
    if (isToday) {
      // Golden sun symbol for today
      final Paint sunPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            AppColors.highlight,
            AppColors.primary.withOpacity(0.8),
            AppColors.primary.withOpacity(0.6),
          ],
          stops: const [0.0, 0.7, 1.0],
        ).createShader(cellRect);

      canvas.drawCircle(size.center(Offset.zero), size.width / 2 - 2, sunPaint);
      
      // Draw sun rays
      _drawSunRays(canvas, size.center(Offset.zero), size.width / 2 - 5);
    } else {
      // Regular embossed circular design
      canvas.drawCircle(size.center(Offset.zero), size.width / 2 - 2, backgroundPaint);
    }

    // Draw border
    canvas.drawCircle(size.center(Offset.zero), size.width / 2 - 2, borderPaint);

    // Draw special day markers
    if (isSpecialDay && specialDayType != null) {
      _drawSpecialDayMarker(canvas, size, specialDayType!);
    }
  }

  void _drawSunRays(Canvas canvas, Offset center, double radius) {
    final Paint rayPaint = Paint()
      ..color = AppColors.highlight.withOpacity(0.8)
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    int rayCount = 12;
    for (int i = 0; i < rayCount; i++) {
      double angle = (i * 360.0 / rayCount) * 3.14159 / 180.0;
      double innerRadius = radius * 0.7;
      double outerRadius = radius * 0.95;
      
      Offset start = Offset(
        center.dx + innerRadius * cos(angle),
        center.dy + innerRadius * sin(angle),
      );
      Offset end = Offset(
        center.dx + outerRadius * cos(angle),
        center.dy + outerRadius * sin(angle),
      );
      
      canvas.drawLine(start, end, rayPaint);
    }
  }

  void _drawSpecialDayMarker(Canvas canvas, Size size, String type) {
    final Paint markerPaint = Paint()
      ..style = PaintingStyle.fill;

    Color markerColor;
    double markerSize;
    
    switch (type) {
      case 'festival':
        markerColor = AppColors.green;
        markerSize = 6.0;
        break;
      case 'holiday':
        markerColor = AppColors.red;
        markerSize = 8.0;
        break;
      default:
        markerColor = AppColors.accent;
        markerSize = 5.0;
    }

    // Draw marker at top-right corner
    Offset markerPosition = Offset(size.width - markerSize - 2, markerSize + 2);
    canvas.drawCircle(markerPosition, markerSize, markerPaint);

    // Add decorative ring around marker
    final Paint ringPaint = Paint()
      ..color = markerColor.withOpacity(0.3)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;
    
    canvas.drawCircle(markerPosition, markerSize + 2, ringPaint);
  }

  @override
  bool shouldRepaint(CalendarCellPainter oldDelegate) {
    return oldDelegate.isToday != isToday ||
           oldDelegate.isSpecialDay != isSpecialDay ||
           oldDelegate.specialDayType != specialDayType ||
           oldDelegate.isCurrentMonth != isCurrentMonth ||
           oldDelegate.backgroundColor != backgroundColor;
  }
}

double cos(double radians) => radians.cos();
double sin(double radians) => radians.sin();