import 'dart:math';
import 'package:flutter/material.dart';

class SpiralChainPainter extends CustomPainter {
  final int totalDays;
  final List<DateTime> completedDates;
  final DateTime startDate;

  SpiralChainPainter({
    required this.totalDays,
    required this.completedDates,
    required this.startDate,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final Paint paint = Paint()..style = PaintingStyle.fill;
    final Paint borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = Colors.grey[300]!;

    // Spiral configurations
    double angle = -pi / 2; // Start from top
    double radius = 30.0;
    double radiusGrowth = 14.0; // How fast spiral grows out
    double angleStep = 0.5; // Distance between circles in radians (approx)
    
    // Adjust based on total items to fit
    // This is a naive spiral. For better packing we might need varying angle steps.
    // Let's use an Archimedean spiral approximation logic
    
    double spaceBetweenCircles = 30.0; // Distance between centers of circles
    // We want to place N circles. 
    // circle radius
    double circleRadius = 12.0;

    // To make it look like the requested image (spiral out), 
    // we can calculate positions.
    
    // Let's iterate and place circles
    // We can use a simple approximate spiral:
    // r = a + b * theta
    // x = r * cos(theta)
    // y = r * sin(theta)
    
    // We need to find theta for each step such that arc length is approx constant.
    // ds = r * dtheta => dtheta = ds / r
    
    double currentTheta = 0.0;
    // initial radius (inner void)
    double currentRadius = 40.0;
    // increment of radius per full turn (distance between arms)
    double armDistance = 35.0; 
    
    // b = armDistance / (2*pi)
    double b = armDistance / (2 * pi);

    for (int i = 0; i < totalDays; i++) {
        // Position
        // currentRadius = initial + b * currentTheta
        // But for discrete steps:
        // dTheta = arcLength / currentRadius
        // arcLength should be enough for proper spacing (e.g. 2 * circleRadius + gap)
        
        final dx = center.dx + currentRadius * cos(currentTheta - pi/2); // -pi/2 to rotate start to top
        final dy = center.dy + currentRadius * sin(currentTheta - pi/2);
        
        final circleCenter = Offset(dx, dy);

        // Check if this day is completed
        // Logic: Day index i corresponds to startDate.add(Duration(days: i))
        final dayDate = startDate.add(Duration(days: i));
        final isCompleted = _isCompleted(dayDate);
        final isToday = _isSameDay(dayDate, DateTime.now());
        final isFuture = dayDate.isAfter(DateTime.now());

        // Draw Logic
        // 1. Draw socket/border
        if (isToday) {
             borderPaint.color = Colors.orange; // Highlight today
             borderPaint.strokeWidth = 3;
        } else {
             borderPaint.color = Colors.grey[300]!;
             borderPaint.strokeWidth = 1.5;
        }
        
        canvas.drawCircle(circleCenter, circleRadius, borderPaint);

        // 2. Fill if completed
        if (isCompleted) {
            paint.color = Colors.green; // Or AppTheme color
            canvas.drawCircle(circleCenter, circleRadius - 2, paint);
        } else if (isToday && !isFuture) {
             // Maybe show a faint indicator that it's waiting
             paint.color = Colors.orange.withOpacity(0.2);
             canvas.drawCircle(circleCenter, circleRadius - 2, paint);
        }

        // Draw Day Number (optional, maybe too small)
        // final textSpan = TextSpan(
        //   text: '${i+1}',
        //   style: TextStyle(color: Colors.black, fontSize: 10),
        // );
        // final tp = TextPainter(text: textSpan, textDirection: TextDirection.ltr);
        // tp.layout();
        // tp.paint(canvas, circleCenter - Offset(tp.width/2, tp.height/2));

        // Increment for next circle
        // Approx arc length = spaceBetweenCircles
        double dTheta = spaceBetweenCircles / currentRadius;
        currentTheta += dTheta;
        currentRadius = 40.0 + b * currentTheta;
    }
  }

  bool _isCompleted(DateTime date) {
    return completedDates.any((d) => _isSameDay(d, date));
  }
  
  bool _isSameDay(DateTime a, DateTime b) {
     return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true; // Simple approach, optimize later
  }
}
