import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// An original animated scene for the bottom of the login screen: a collection
/// van carrying oil drums, driving on, with parallax buildings, a scrolling
/// road and spinning wheels. One orchestrated motion moment — the rest of the
/// app stays still.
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

    // Van: bob up and down, wheels spin.
    final bob = math.sin(t * twoPi * 3) * 1.6;
    final base = Offset(size.width * 0.5, groundY - bob);
    final wheelRot = t * twoPi * 6; // 6 full turns per loop → seamless
    _drawVan(canvas, base, wheelRot, t);
  }

  void _drawBuildings(Canvas canvas, Size size, double groundY) {
    final offset = (t * size.width * 0.5) % 120;
    final far = Paint()..color = AppColors.ink.withValues(alpha: 0.06);
    final near = Paint()..color = AppColors.ink.withValues(alpha: 0.10);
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

  void _drawVan(Canvas canvas, Offset base, double wheelRot, double t) {
    canvas.save();
    canvas.translate(base.dx, base.dy);

    const oil = Color(0xFFBE8A2E); // used-oil amber
    const oilDark = Color(0xFF8A5E12);
    const oilLid = Color(0xFFE0B257);
    const glass = Color(0xFFBFD4E8);

    // Soft ground shadow.
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(0, 2), width: 120, height: 14),
      Paint()..color = AppColors.ink.withValues(alpha: 0.10),
    );

    // Exhaust puffs trailing behind, rising and fading.
    for (int i = 0; i < 3; i++) {
      final phase = (t * 3 + i * 0.33) % 1.0;
      final px = -46 - phase * 26;
      final py = -16 - phase * 10;
      final r = 2.5 + phase * 4;
      canvas.drawCircle(
        Offset(px, py),
        r,
        Paint()
          ..color = AppColors.muted.withValues(alpha: 0.22 * (1 - phase)),
      );
    }

    // Speed lines behind the van.
    final pulse = 0.5 + 0.5 * math.sin(t * math.pi * 2 * 2);
    final speedPaint = Paint()
      ..color = AppColors.brand.withValues(alpha: 0.30)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    for (int i = 0; i < 3; i++) {
      final ly = -22.0 - i * 9;
      final len = 12 + pulse * 10;
      canvas.drawLine(
          Offset(-58 - i * 6, ly), Offset(-58 - i * 6 - len, ly), speedPaint);
    }

    // Wheels (drawn first so the body sits over their tops).
    const wheelR = 12.0;
    _drawWheel(canvas, const Offset(-28, -12), wheelR, wheelRot);
    _drawWheel(canvas, const Offset(28, -12), wheelR, wheelRot);

    // Van body.
    final body = RRect.fromRectAndRadius(
        const Rect.fromLTRB(-44, -40, 44, -14), const Radius.circular(7));
    canvas.drawRRect(body, Paint()..color = AppColors.brand);
    // lower trim band
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          const Rect.fromLTRB(-44, -20, 44, -14), const Radius.circular(4)),
      Paint()..color = AppColors.brandDeep,
    );

    // Windshield + side window (front is to the right).
    final windshield = Path()
      ..moveTo(40, -38)
      ..lineTo(40, -26)
      ..lineTo(26, -26)
      ..lineTo(26, -38)
      ..close();
    canvas.drawPath(windshield, Paint()..color = glass);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          const Rect.fromLTRB(8, -37, 22, -27), const Radius.circular(2)),
      Paint()..color = glass,
    );

    // Company panel on the cargo side with a drop mark.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          const Rect.fromLTRB(-38, -34, -6, -22), const Radius.circular(4)),
      Paint()..color = AppColors.ink,
    );
    canvas.drawCircle(const Offset(-30, -28), 3.4, Paint()..color = oilLid);

    // Headlight + faint beam.
    canvas.drawCircle(
        const Offset(42, -18), 2.6, Paint()..color = const Color(0xFFFFE08A));
    final beam = Path()
      ..moveTo(44, -20)
      ..lineTo(74, -14)
      ..lineTo(74, -24)
      ..close();
    canvas.drawPath(
        beam, Paint()..color = const Color(0xFFFFE08A).withValues(alpha: 0.16));

    // Roof rack bar.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          const Rect.fromLTRB(-34, -42, 24, -39), const Radius.circular(2)),
      Paint()..color = const Color(0xFF2A2F45),
    );

    // Oil drums standing on the roof.
    const drumX = [-24.0, -2.0, 18.0];
    for (int i = 0; i < drumX.length; i++) {
      final jiggle = math.sin(t * math.pi * 2 * 3 + i * 1.1) * 1.0;
      _drawDrum(canvas, Offset(drumX[i], -41 + jiggle), oil, oilDark, oilLid);
    }

    canvas.restore();
  }

  /// Draws an upright oil drum whose base sits at [baseCenter].
  void _drawDrum(
    Canvas canvas,
    Offset baseCenter,
    Color body,
    Color band,
    Color lid,
  ) {
    const w = 13.0;
    const h = 19.0;
    final left = baseCenter.dx - w / 2;
    final right = baseCenter.dx + w / 2;
    final bottom = baseCenter.dy;
    final top = baseCenter.dy - h;

    // Body.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          Rect.fromLTRB(left, top, right, bottom), const Radius.circular(2)),
      Paint()..color = body,
    );
    // Band rings.
    final bandPaint = Paint()
      ..color = band
      ..strokeWidth = 2;
    canvas.drawLine(
        Offset(left, top + h * 0.35), Offset(right, top + h * 0.35), bandPaint);
    canvas.drawLine(
        Offset(left, top + h * 0.65), Offset(right, top + h * 0.65), bandPaint);
    // Highlight.
    canvas.drawLine(
      Offset(left + 2, top + 3),
      Offset(left + 2, bottom - 3),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.22)
        ..strokeWidth = 1.5,
    );
    // Lid.
    canvas.drawOval(
      Rect.fromCenter(center: Offset(baseCenter.dx, top), width: w, height: 5),
      Paint()..color = lid,
    );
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
