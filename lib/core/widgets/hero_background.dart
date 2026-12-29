import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// The blue header surface with its pattern of triangles and diamonds.
class HeroBackground extends StatelessWidget {
  const HeroBackground({this.borderRadius = BorderRadius.zero, this.child, super.key});

  final BorderRadius borderRadius;
  final Widget? child;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: borderRadius,
    child: ColoredBox(
      color: context.appColors.hero,
      child: CustomPaint(painter: _PatternPainter(context.appColors.heroPattern), child: child),
    ),
  );
}

class _PatternPainter extends CustomPainter {
  const _PatternPainter(this.color);

  static const _cell = 40.0;
  static const _period = 280.0;

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    // Each row repeats the one above, moved 80 to the left.
    for (var row = 0; row * _cell < size.height; row++) {
      final y = row * _cell;
      for (var x = -(row * 80 % _period); x < size.width; x += _period) {
        path
          ..addPolygon([Offset(x, y), Offset(x + 40, y), Offset(x, y + 40)], true)
          ..addPolygon([Offset(x + 80, y), Offset(x + 80, y + 40), Offset(x + 40, y + 40)], true)
          ..addPolygon([
            Offset(x + 260, y + 4),
            Offset(x + 276, y + 20),
            Offset(x + 260, y + 36),
            Offset(x + 244, y + 20),
          ], true);
      }
    }
    canvas
      ..clipRect(Offset.zero & size)
      ..drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_PatternPainter oldDelegate) => oldDelegate.color != color;
}
