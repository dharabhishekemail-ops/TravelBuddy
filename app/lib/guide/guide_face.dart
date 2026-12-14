import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../theme/tb_theme.dart';
import 'visemes.dart';

/// How the guide looks for a mouth shape and eye state.  The drawn
/// [PlaceholderAppearance] stands in until the realistic portrait frames
/// exist (docs/research/AVATAR_ON_DEVICE.md); those become a second
/// implementation, so nothing else changes.
abstract class GuideAppearance {
  const GuideAppearance();
  Widget build(BuildContext context, Viseme mouth, bool eyesClosed);
}

class PlaceholderAppearance extends GuideAppearance {
  const PlaceholderAppearance();

  @override
  Widget build(BuildContext context, Viseme mouth, bool eyesClosed) =>
      CustomPaint(
        painter: _PlaceholderFacePainter(mouth, eyesClosed),
        child: const SizedBox.expand(),
      );
}

class _PlaceholderFacePainter extends CustomPainter {
  _PlaceholderFacePainter(this.mouth, this.eyesClosed);

  final Viseme mouth;
  final bool eyesClosed;

  @override
  void paint(Canvas canvas, Size size) {
    final s = min(size.width, size.height);
    final c = Offset(size.width / 2, size.height / 2 + s * 0.04);
    final skin = Paint()..color = const Color(0xFFE6BFA3);
    final hair = Paint()..color = const Color(0xFF1B1F2B);
    final dark = Paint()..color = const Color(0xFF2A2026);
    // Shoulders.
    canvas.drawOval(
      Rect.fromCenter(
        center: c + Offset(0, s * 0.52),
        width: s * 0.86,
        height: s * 0.5,
      ),
      Paint()..color = TbColors.voice,
    );
    // Neck and head.
    canvas.drawRect(
      Rect.fromCenter(
        center: c + Offset(0, s * 0.22),
        width: s * 0.16,
        height: s * 0.2,
      ),
      skin,
    );
    canvas.drawOval(
      Rect.fromCenter(center: c, width: s * 0.42, height: s * 0.5),
      skin,
    );
    // Hair.
    canvas.drawArc(
      Rect.fromCenter(
        center: c - Offset(0, s * 0.04),
        width: s * 0.46,
        height: s * 0.5,
      ),
      pi,
      pi,
      true,
      hair,
    );
    // Eyes.
    for (final dx in [-0.08, 0.08]) {
      final e = c + Offset(s * dx, -s * 0.02);
      if (eyesClosed) {
        canvas.drawLine(
          e - Offset(s * 0.025, 0),
          e + Offset(s * 0.025, 0),
          dark..strokeWidth = s * 0.008,
        );
      } else {
        canvas.drawCircle(e, s * 0.016, dark);
      }
    }
    // Mouth.
    final m = c + Offset(0, s * 0.13);
    final lips = Paint()..color = const Color(0xFF9C4A3C);
    final (w, h) = switch (mouth) {
      Viseme.rest => (0.09, 0.012),
      Viseme.open => (0.08, 0.06),
      Viseme.wide => (0.11, 0.03),
      Viseme.round => (0.05, 0.05),
      Viseme.closed => (0.08, 0.008),
      Viseme.teeth => (0.09, 0.022),
    };
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: m, width: s * w, height: s * h),
        Radius.circular(s * 0.03),
      ),
      lips,
    );
  }

  @override
  bool shouldRepaint(_PlaceholderFacePainter old) =>
      old.mouth != mouth || old.eyesClosed != eyesClosed;
}

/// The guide's face: shows [mouth] and blinks now and then.  With reduced
/// motion (the phone's or the app's setting) it holds still: no blinking and
/// a resting mouth, while captions carry the speech.  Hidden, it holds still
/// too.
class GuideFace extends StatefulWidget {
  const GuideFace({
    super.key,
    required this.mouth,
    this.appearance = const PlaceholderAppearance(),
    this.random,
  });

  final Viseme mouth;
  final GuideAppearance appearance;

  /// For tests: makes the blink schedule repeatable.
  final Random? random;

  @override
  State<GuideFace> createState() => _GuideFaceState();
}

class _GuideFaceState extends State<GuideFace> {
  late final Random _random = widget.random ?? Random();
  Timer? _timer;
  bool _eyesClosed = false;
  bool _still = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Still with reduced motion, and while nobody can see it (another tab, a
    // screen on top): no timers, no repaints.
    final still =
        MediaQuery.disableAnimationsOf(context) ||
        !TickerMode.valuesOf(context).enabled;
    if (still != _still || _timer == null) {
      _still = still;
      _timer?.cancel();
      _timer = null;
      _eyesClosed = false;
      if (!still) _scheduleBlink();
    }
  }

  void _scheduleBlink() {
    final wait = Duration(milliseconds: 2500 + _random.nextInt(2500));
    _timer = Timer(wait, () {
      if (!mounted) return;
      setState(() => _eyesClosed = true);
      _timer = Timer(const Duration(milliseconds: 140), () {
        if (!mounted) return;
        setState(() => _eyesClosed = false);
        _scheduleBlink();
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.appearance.build(
    context,
    _still ? Viseme.rest : widget.mouth,
    _eyesClosed,
  );
}
