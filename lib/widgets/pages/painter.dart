import 'dart:math';
import 'package:material_ui/material_ui.dart';

class StarGridBackground extends StatelessWidget {
  const StarGridBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // 1. Deep dark navy/charcoal base color
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0D1117), // Very dark navy-black at top
            Color(0xFF161B26), // Slightly lighter dark slate at bottom
          ],
        ),
      ),
      // 2. Draw the faint grid lines and tiny stars on top
      child: CustomPaint(
        painter: _GridAndStarsPainter(),
        size: Size.infinite,
      ),
    );
  }
}

class _GridAndStarsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Faint grid line style
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.04) // Very subtle 4% white
      ..strokeWidth = 1.0;

    const double step = 45.0; // Size of each grid square

    // Draw vertical lines
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }

    // Draw horizontal lines
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Draw tiny random stars (fixed seed so they don't flicker on rebuild)
    final random = Random(42);
    final starPaint = Paint()..color = Colors.white.withValues(alpha: 0.35);

    for (int i = 0; i < 45; i++) {
      final dx = random.nextDouble() * size.width;
      final dy = random.nextDouble() * (size.height * 0.45); // Top half only
      final radius = random.nextDouble() * 1.2 + 0.4;
      canvas.drawCircle(Offset(dx, dy), radius, starPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
