import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// A stylized, offline "map" for the detail header: city blocks, a route line
/// from the rider to the destination pin. Not a real map — the live map opens
/// in Google Maps via the directions button.
class RouteMap extends StatelessWidget {
  const RouteMap({super.key, this.height = 240});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(painter: _RouteMapPainter()),
    );
  }
}

class _RouteMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()..color = const Color(0xFFE7ECF4);
    canvas.drawRect(Offset.zero & size, bg);

    // City blocks laid on a grid, leaving "streets" as the paper gaps.
    final block = Paint()..color = const Color(0xFFF4F7FB);
    const cell = 46.0;
    const gap = 10.0;
    final rnd = math.Random(7);
    for (double y = -cell; y < size.height + cell; y += cell + gap) {
      for (double x = -cell; x < size.width + cell; x += cell + gap) {
        final jitter = rnd.nextDouble() * 6;
        final rect = Rect.fromLTWH(x, y, cell - jitter, cell - jitter);
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, const Radius.circular(5)),
          block,
        );
      }
    }

    // A couple of subtle main roads.
    final road = Paint()
      ..color = Colors.white
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
        Offset(0, size.height * 0.68), Offset(size.width, size.height * 0.52), road);
    canvas.drawLine(
        Offset(size.width * 0.3, 0), Offset(size.width * 0.42, size.height), road);

    // Route from origin (bottom-left) to destination (upper-right).
    final origin = Offset(size.width * 0.22, size.height * 0.80);
    final dest = Offset(size.width * 0.72, size.height * 0.34);
    final path = Path()
      ..moveTo(origin.dx, origin.dy)
      ..lineTo(size.width * 0.22, size.height * 0.56)
      ..lineTo(size.width * 0.5, size.height * 0.56)
      ..lineTo(size.width * 0.5, size.height * 0.34)
      ..lineTo(dest.dx, dest.dy);

    final routeGlow = Paint()
      ..color = AppColors.brand.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    final route = Paint()
      ..color = AppColors.brand
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.5
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, routeGlow);
    canvas.drawPath(path, route);

    // Origin dot (rider).
    canvas.drawCircle(origin, 9, Paint()..color = Colors.white);
    canvas.drawCircle(origin, 6, Paint()..color = AppColors.ink);

    // Destination pin.
    _drawPin(canvas, dest);
  }

  void _drawPin(Canvas canvas, Offset tip) {
    final pinColor = Paint()..color = AppColors.brand;
    final r = 13.0;
    final center = Offset(tip.dx, tip.dy - r - 6);

    final path = Path()
      ..moveTo(tip.dx, tip.dy)
      ..quadraticBezierTo(
          center.dx - r, center.dy + r * 0.6, center.dx - r, center.dy)
      ..arcToPoint(Offset(center.dx + r, center.dy),
          radius: Radius.circular(r), clockwise: true)
      ..quadraticBezierTo(
          center.dx + r, center.dy + r * 0.6, tip.dx, tip.dy)
      ..close();

    canvas.drawShadow(path, Colors.black.withValues(alpha: 0.4), 4, false);
    canvas.drawPath(path, pinColor);
    canvas.drawCircle(center, 5, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
