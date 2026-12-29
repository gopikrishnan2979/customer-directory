import 'dart:math';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum StateIllustrationKind { empty, offline, serverError }

/// The tile from the header pattern: drawn as outlines when nothing was found,
/// split in two when offline, and with its center knocked loose on an error.
class StateIllustration extends StatelessWidget {
  const StateIllustration(this.kind, {super.key});

  final StateIllustrationKind kind;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: CustomPaint(
      size: const Size.square(144),
      painter: _TilePainter(
        kind: kind,
        strong: context.colors.primary,
        soft: context.colors.primary.withValues(alpha: 0.28),
        muted: context.colors.onSurfaceVariant.withValues(alpha: 0.35),
        error: context.colors.error,
      ),
    ),
  );
}

class _TilePainter extends CustomPainter {
  const _TilePainter({
    required this.kind,
    required this.strong,
    required this.soft,
    required this.muted,
    required this.error,
  });

  static const _corners = [
    [Offset(0, 0), Offset(30, 0), Offset(0, 30)],
    [Offset(90, 0), Offset(120, 0), Offset(120, 30)],
    [Offset(0, 90), Offset(0, 120), Offset(30, 120)],
    [Offset(120, 90), Offset(120, 120), Offset(90, 120)],
  ];
  static const _diamonds = [
    Offset(45, 15),
    Offset(75, 15),
    Offset(15, 45),
    Offset(105, 45),
    Offset(15, 75),
    Offset(105, 75),
    Offset(45, 105),
    Offset(75, 105),
  ];
  static const _middle = Offset(60, 60);

  final StateIllustrationKind kind;
  final Color strong;
  final Color soft;
  final Color muted;
  final Color error;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(12, 12);
    switch (kind) {
      case StateIllustrationKind.empty:
        final outline = Paint()
          ..color = muted
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6;
        _drawTile(canvas, corner: outline, diamond: outline);
        canvas.drawRect(Rect.fromCenter(center: _middle, width: 48, height: 48), outline);
      case StateIllustrationKind.serverError:
        _drawTile(canvas, corner: Paint()..color = strong, diamond: Paint()..color = soft);
        canvas
          ..translate(_middle.dx, _middle.dy)
          ..rotate(24 * pi / 180)
          ..drawRect(
            Rect.fromCenter(center: Offset.zero, width: 48, height: 48),
            Paint()..color = error,
          );
      case StateIllustrationKind.offline:
        _drawHalf(canvas, isLeft: true, corner: strong, diamond: soft);
        _drawHalf(canvas, isLeft: false, corner: muted, diamond: muted.withValues(alpha: 0.2));
    }
  }

  void _drawHalf(
    Canvas canvas, {
    required bool isLeft,
    required Color corner,
    required Color diamond,
  }) {
    final half = Rect.fromLTWH(isLeft ? 0 : 60, 0, 60, 120);
    canvas
      ..save()
      ..translate(isLeft ? -9 : 9, isLeft ? -6 : 6)
      ..clipRect(half);
    _drawTile(canvas, corner: Paint()..color = corner, diamond: Paint()..color = diamond);
    canvas
      ..drawRect(Rect.fromCenter(center: _middle, width: 58, height: 58), Paint()..color = corner)
      ..restore();
  }

  void _drawTile(Canvas canvas, {required Paint corner, required Paint diamond}) {
    for (final points in _corners) {
      canvas.drawPath(Path()..addPolygon(points, true), corner);
    }
    for (final center in _diamonds) {
      canvas.drawPath(
        Path()..addPolygon([
          center + const Offset(0, -13),
          center + const Offset(13, 0),
          center + const Offset(0, 13),
          center + const Offset(-13, 0),
        ], true),
        diamond,
      );
    }
  }

  @override
  bool shouldRepaint(_TilePainter oldDelegate) =>
      oldDelegate.kind != kind || oldDelegate.strong != strong || oldDelegate.muted != muted;
}
