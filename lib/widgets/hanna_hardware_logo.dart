import 'package:flutter/material.dart';

/// Hanna Software Series — Hardware ka HD logo (app icon jaisa, series ka andaaz): steel grey background,
/// patli gold ring, gold "H" ke do sutoon, beech mein hathora.
/// Asal design: app_icon/hanna_hardware_icon.svg (512 x 512) — yahan usi naap se CustomPaint.
class HannaHardwareLogo extends StatelessWidget {
  const HannaHardwareLogo({super.key, this.size = 64, this.glow = false});

  final double size;

  /// Gold chamak (hero / license / about par).
  final bool glow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.22),
        boxShadow: [
          if (glow) BoxShadow(color: const Color(0xFFE3B861).withValues(alpha: 0.35), blurRadius: size * 0.4),
          BoxShadow(color: Colors.black.withValues(alpha: 0.28), blurRadius: size * 0.12, offset: Offset(0, size * 0.04)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.22),
        child: CustomPaint(size: Size.square(size), painter: const _LogoPainter()),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  const _LogoPainter();

  Paint _vgrad(Rect r, List<Color> colors, [List<double>? stops]) => Paint()
    ..isAntiAlias = true
    ..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: colors, stops: stops)
        .createShader(r);

  void _shadowPath(Canvas canvas, Path p) {
    canvas.drawPath(
      p.shift(const Offset(0, 5)),
      Paint()
        ..isAntiAlias = true
        ..color = Colors.black.withValues(alpha: 0.5)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 512, size.height / 512);
    const full = Rect.fromLTWH(0, 0, 512, 512);

    // Background: steel grey radial (Hanna series: har app ka apna rang)
    canvas.drawRect(
      full,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0, -0.24),
          radius: 0.75,
          colors: [Color(0xFF7C8A97), Color(0xFF3F4B56), Color(0xFF151B21)],
          stops: [0, 0.6, 1],
        ).createShader(full),
    );

    // Patli gold ring
    canvas.drawCircle(
      const Offset(256, 256),
      222,
      Paint()
        ..isAntiAlias = true
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFBE7A6), Color(0xFFE1B45A), Color(0xFFB98632), Color(0xFFF3D58C)],
          stops: [0, 0.45, 0.75, 1],
        ).createShader(const Rect.fromLTWH(34, 34, 444, 444)),
    );

    // Gold "H" sutoon
    final left = Path()
      ..addRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(136, 124, 60, 264), const Radius.circular(30)));
    final right = Path()
      ..addRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(316, 124, 60, 264), const Radius.circular(30)));
    const goldV = [Color(0xFFFCEBB3), Color(0xFFDDAE52), Color(0xFFA9772A)];
    _shadowPath(canvas, left);
    _shadowPath(canvas, right);
    canvas.drawPath(left, _vgrad(left.getBounds(), goldV, const [0, 0.5, 1]));
    canvas.drawPath(right, _vgrad(right.getBounds(), goldV, const [0, 0.5, 1]));

    // Beech mein hathora: lakri ka dasta + lohe ka sar
    final handle = hammerHandlePath();
    final head = hammerHeadPath();
    _shadowPath(canvas, handle);
    _shadowPath(canvas, head);
    canvas.drawPath(
      handle,
      Paint()
        ..isAntiAlias = true
        ..shader = const LinearGradient(colors: [Color(0xFFE9C58A), Color(0xFFB07A3C)]).createShader(handle.getBounds()),
    );
    canvas.drawPath(head, _vgrad(head.getBounds(), const [Color(0xFFFFFFFF), Color(0xFFC3CDD6)]));
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _LogoPainter old) => false;
}

/// Hathore ka dasta (512 x 512 icon ke naap mein).
Path hammerHandlePath() => Path()
  ..addRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(246, 222, 26, 118), const Radius.circular(11)));

/// Hathore ka sar: baayen chapta munh, daayen keel nikalne wala panja.
Path hammerHeadPath() => Path()
  ..moveTo(208, 194)
  ..quadraticBezierTo(208, 186, 216, 186)
  ..lineTo(240, 186)
  ..lineTo(240, 192)
  ..lineTo(272, 192)
  ..quadraticBezierTo(294, 190, 306, 208)
  ..quadraticBezierTo(290, 208, 280, 226)
  ..lineTo(240, 226)
  ..lineTo(240, 232)
  ..lineTo(216, 232)
  ..quadraticBezierTo(208, 232, 208, 224)
  ..close();

/// Chhota ek-rang hathora (cards, watermark).
class HardwareMark extends StatelessWidget {
  const HardwareMark({super.key, this.size = 24, this.color = const Color(0xFF4A5F70)});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => CustomPaint(size: Size.square(size), painter: _HardwareMarkPainter(color));
}

class _HardwareMarkPainter extends CustomPainter {
  const _HardwareMarkPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    // Nishaan ka dabba: x 208..306, y 186..340 — oonchai ke hisaab se, beech mein.
    final k = size.height / 154;
    canvas.save();
    canvas.translate((size.width - 98 * k) / 2, 0);
    canvas.scale(k);
    canvas.translate(-208, -186);
    final paint = Paint()
      ..isAntiAlias = true
      ..color = color;
    canvas.drawPath(Path.combine(PathOperation.union, hammerHandlePath(), hammerHeadPath()), paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _HardwareMarkPainter old) => old.color != color;
}
