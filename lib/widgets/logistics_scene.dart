import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// An original animated scene for the bottom of the login screen: a delivery
/// scooter riding on, with parallax buildings, a scrolling road and spinning
/// wheels. One orchestrated motion moment — the rest of the app stays still.
class LogisticsScene extends StatefulWidget {
  const LogisticsScene({super.key, this.height = 200});

  final double height;

  @override
  State<LogisticsScene> createState() => _LogisticsSceneState();
}

class _LogisticsSceneState extends State<LogisticsScene>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Respect the OS "reduce motion" setting: hold a static frame.
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (reduce && _c.isAnimating) {
      _c.stop();
    } else if (!reduce && !_c.isAnimating) {
      _c.repeat();
    }

    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => CustomPaint(
          painter: _ScenePainter(reduce ? 0.12 : _c.value),
        ),
      ),
    );
  }
}

class _ScenePainter extends CustomPainter {
  _ScenePainter(this.t);

  /// Loop position, 0..1.
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final groundY = size.height - 26;
    final twoPi = math.pi * 2;

    _drawBuildings(canvas, size, groundY);
    _drawRoad(canvas, size, groundY);

    // Scooter: bob up and down, wheels spin.
    final bob = math.sin(t * twoPi * 3) * 2.0;
    final base = Offset(size.width * 0.5, groundY - bob);
    final wheelRot = t * twoPi * 6; // 6 full turns per loop → seamless
    _drawScooter(canvas, base, wheelRot, t);
  }

  void _drawBuildings(Canvas canvas, Size size, double groundY) {
    final offset = (t * size.width * 0.5) % 120;
    final far = Paint()..color = AppColors.ink.withValues(alpha: 0.06);
    final near = Paint()..color = AppColors.ink.withValues(alpha: 0.10);
    // heights pattern, repeated across the width (+ a wrap-around copy)
    const heights = [56.0, 84.0, 44.0, 72.0, 60.0, 90.0, 50.0];
    const spacing = 60.0;
    for (int pass = 0; pass < 2; pass++) {
      for (int i = -1; i <= size.width ~/ spacing + 1; i++) {
        final h = heights[(i + pass * 3).abs() % heights.length];
        final x = i * spacing - offset - pass * 24;
        final paint = pass == 0 ? far : near;
        final rect = Rect.fromLTWH(x, groundY - h, spacing - 14, h);
        canvas.drawRRect(
          RRect.fromRectAndCorners(rect,
              topLeft: const Radius.circular(4),
              topRight: const Radius.circular(4)),
          paint,
        );
      }
    }
  }

  void _drawRoad(Canvas canvas, Size size, double groundY) {
    final road = Paint()..color = const Color(0xFFE4E9F1);
    canvas.drawRect(
        Rect.fromLTWH(0, groundY, size.width, size.height - groundY), road);
    canvas.drawRect(
        Rect.fromLTWH(0, groundY, size.width, 2),
        Paint()..color = AppColors.ink.withValues(alpha: 0.08));

    // Scrolling centre dashes to imply forward motion.
    final dash = Paint()
      ..color = AppColors.brand.withValues(alpha: 0.55)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    const dashW = 18.0;
    const gap = 22.0;
    final shift = (t * (dashW + gap) * 3) % (dashW + gap);
    final y = groundY + (size.height - groundY) / 2;
    for (double x = -dashW - shift; x < size.width + dashW; x += dashW + gap) {
      canvas.drawLine(Offset(x, y), Offset(x + dashW, y), dash);
    }
  }

  void _drawScooter(Canvas canvas, Offset base, double wheelRot, double t) {
    canvas.save();
    canvas.translate(base.dx, base.dy);

    // Soft ground shadow.
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(0, 2), width: 108, height: 14),
      Paint()..color = AppColors.ink.withValues(alpha: 0.10),
    );

    // Speed lines behind the scooter, length pulsing.
    final pulse = 0.5 + 0.5 * math.sin(t * math.pi * 2 * 2);
    final speedPaint = Paint()
      ..color = AppColors.brand.withValues(alpha: 0.35)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    for (int i = 0; i < 3; i++) {
      final ly = -14.0 - i * 10;
      final len = 14 + pulse * 10;
      canvas.drawLine(
          Offset(-52 - i * 6, ly), Offset(-52 - i * 6 - len, ly), speedPaint);
    }

    const rearWheel = Offset(-30, -16);
    const frontWheel = Offset(32, -16);
    const wheelR = 16.0;
    _drawWheel(canvas, rearWheel, wheelR, wheelRot);
    _drawWheel(canvas, frontWheel, wheelR, wheelRot);

    // Scooter body (single smooth orange silhouette).
    final body = Path()
      ..moveTo(-44, -14)
      ..cubicTo(-48, -30, -30, -34, -16, -30)
      ..lineTo(-4, -30)
      ..cubicTo(6, -30, 8, -22, 16, -20)
      ..lineTo(24, -18)
      ..cubicTo(30, -18, 30, -26, 34, -34)
      ..cubicTo(38, -40, 44, -40, 44, -34)
      ..cubicTo(44, -26, 38, -18, 32, -12)
      ..lineTo(16, -10)
      ..cubicTo(-6, -8, -30, -8, -44, -14)
      ..close();
    canvas.drawPath(body, Paint()..color = AppColors.brand);

    // Seat.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          const Rect.fromLTRB(-22, -34, -2, -29), const Radius.circular(3)),
      Paint()..color = const Color(0xFF2A2F45),
    );

    // Delivery box on the back, with a small logo square.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          const Rect.fromLTRB(-48, -54, -22, -32), const Radius.circular(5)),
      Paint()..color = AppColors.ink,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          const Rect.fromLTRB(-40, -48, -30, -38), const Radius.circular(2)),
      Paint()..color = AppColors.brand,
    );

    // Rider: leaning torso, helmet, arm to the handlebar.
    canvas.save();
    canvas.translate(-2, -30);
    canvas.rotate(-0.32);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          const Rect.fromLTRB(-7, -24, 7, 2), const Radius.circular(7)),
      Paint()..color = const Color(0xFF2A2F45),
    );
    canvas.restore();

    // Arm.
    canvas.drawLine(
      const Offset(6, -34),
      const Offset(30, -30),
      Paint()
        ..color = const Color(0xFF2A2F45)
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round,
    );

    // Helmet + visor.
    const head = Offset(10, -50);
    canvas.drawCircle(head, 8, Paint()..color = AppColors.brand);
    final visor = Path()
      ..moveTo(head.dx + 2, head.dy - 2)
      ..lineTo(head.dx + 9, head.dy)
      ..lineTo(head.dx + 8, head.dy + 4)
      ..lineTo(head.dx + 2, head.dy + 3)
      ..close();
    canvas.drawPath(visor, Paint()..color = const Color(0xFF2A2F45));

    // Handlebar grip.
    canvas.drawLine(
      const Offset(30, -34),
      const Offset(37, -40),
      Paint()
        ..color = const Color(0xFF2A2F45)
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round,
    );

    // Headlight + faint beam.
    canvas.drawCircle(
        const Offset(43, -30), 3.2, Paint()..color = const Color(0xFFFFE08A));
    final beam = Path()
      ..moveTo(45, -32)
      ..lineTo(78, -24)
      ..lineTo(78, -38)
      ..close();
    canvas.drawPath(
        beam, Paint()..color = const Color(0xFFFFE08A).withValues(alpha: 0.18));

    canvas.restore();
  }

  void _drawWheel(Canvas canvas, Offset c, double r, double rot) {
    canvas.drawCircle(c, r, Paint()..color = const Color(0xFF22263A));
    canvas.drawCircle(c, r * 0.58, Paint()..color = const Color(0xFF3A4061));

    final spoke = Paint()
      ..color = const Color(0xFF8A91A8)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (int i = 0; i < 6; i++) {
      final a = rot + i * math.pi / 3;
      final p1 = c + Offset(math.cos(a), math.sin(a)) * (r * 0.2);
      final p2 = c + Offset(math.cos(a), math.sin(a)) * (r * 0.52);
      canvas.drawLine(p1, p2, spoke);
    }
    canvas.drawCircle(c, r * 0.16, Paint()..color = const Color(0xFF22263A));
  }

  @override
  bool shouldRepaint(covariant _ScenePainter oldDelegate) =>
      oldDelegate.t != t;
}
