import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'visemes.dart';

/// How the guide looks for a mouth shape and eye state.
abstract class GuideAppearance {
  const GuideAppearance();
  Widget build(BuildContext context, Viseme mouth, bool eyesClosed);

  /// Loads what [build] will show, so the first words do not flicker: the
  /// resting face and blink, and the mouth shapes too if [talking].
  void precache(BuildContext context, {required bool talking}) {}
}

/// The guide (WP-28, HUM-01): an original, fictional person made with an
/// image generator, in one picture per mouth shape plus one with the eyes
/// closed, all from the same portrait so only the mouth or eyes change
/// (docs/design/GUIDE_PORTRAIT_BRIEF.md, GUIDE_PORTRAIT_RECORD.md).  The app
/// labels her as an AI guide (CON-01).
class PhotoAppearance extends GuideAppearance {
  const PhotoAppearance({this.folder = 'assets/guide/guide1'});

  /// Holds rest, open, wide, round, closed, teeth and blink (.jpg).
  final String folder;

  /// Every picture of this guide.
  List<String> get assets => [
    for (final v in Viseme.values) '$folder/${v.name}.jpg',
    '$folder/blink.jpg',
  ];

  /// The pictures of a face that does not talk.
  List<String> get stillAssets => ['$folder/rest.jpg', '$folder/blink.jpg'];

  /// The picture for [mouth]; a blink shows only with the mouth at rest.
  String assetFor(Viseme mouth, bool eyesClosed) =>
      '$folder/${eyesClosed && mouth == Viseme.rest ? 'blink' : mouth.name}.jpg';

  @override
  void precache(BuildContext context, {required bool talking}) {
    // Only the resting face and its blink are shown (no mouth pictures).
    for (final a in stillAssets) {
      precacheImage(AssetImage(a), context, onError: (_, _) {});
    }
  }

  @override
  Widget build(BuildContext context, Viseme mouth, bool eyesClosed) =>
      Image.asset(
        assetFor(mouth, eyesClosed),
        // Fills the card; a wider card keeps the eyes in view.
        fit: BoxFit.cover,
        alignment: const Alignment(0, -0.35),
        // No blank frame between two pictures.
        gaplessPlayback: true,
        // The picture's meaning ("AI guide") is given by its card.
        excludeFromSemantics: true,
        // A picture that cannot be loaded falls back to the resting face.
        errorBuilder: (_, error, _) {
          assert(() {
            debugPrint('Guide picture failed: $error');
            return true;
          }());
          return mouth == Viseme.rest && !eyesClosed
              ? const SizedBox.expand()
              : build(context, Viseme.rest, false);
        },
      );
}

/// The guide's face: shows [mouth] and blinks now and then.  With reduced
/// motion (the phone's or the app's setting) it holds still: no blinking and
/// a resting mouth, while captions carry the speech.  Hidden, it holds still
/// too.
class GuideFace extends StatefulWidget {
  const GuideFace({
    super.key,
    required this.mouth,
    this.appearance = const PhotoAppearance(),
    this.talking = false,
    this.random,
  });

  /// The face will move its mouth (the guide screen): its mouth pictures are
  /// loaded ahead too.  Today shows a still face and loads only two.
  final bool talking;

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
  bool _precached = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Still with reduced motion, and while nobody can see it (another tab, a
    // screen on top): no timers, no repaints.
    final still =
        MediaQuery.disableAnimationsOf(context) ||
        !TickerMode.valuesOf(context).enabled;
    if (!_precached) {
      _precached = true;
      widget.appearance.precache(context, talking: widget.talking);
    }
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
  void didUpdateWidget(GuideFace old) {
    super.didUpdateWidget(old);
    if (old.appearance != widget.appearance || old.talking != widget.talking) {
      widget.appearance.precache(context, talking: widget.talking);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // No mouth pictures swapped in turn: a still portrait cannot lip-sync,
    // and Abhishek judged it horrible (24-Dec and 29-Dec-2026).  Only Lina's
    // video face moves her lips.  While her voice plays, a small sound-level
    // mark on the picture says so, honestly.
    final face = widget.appearance.build(context, Viseme.rest, _eyesClosed);
    final level = _still ? 0 : _levelOf(widget.mouth);
    if (!widget.talking) return face;
    return Stack(
      fit: StackFit.passthrough,
      children: [
        face,
        PositionedDirectional(
          bottom: 14,
          start: 0,
          end: 0,
          child: Center(child: _VoiceLevel(level: level)),
        ),
      ],
    );
  }

  /// How loud the voice is now, 0 (silent) to 4, from the mouth shape the
  /// speech timing asks for.
  static int _levelOf(Viseme v) => switch (v) {
    Viseme.rest => 0,
    Viseme.closed => 1,
    Viseme.round => 2,
    Viseme.wide => 3,
    Viseme.open || Viseme.teeth => 4,
  };
}

/// Five gold bars that rise with Lina's voice; hidden while she is silent.
class _VoiceLevel extends StatelessWidget {
  const _VoiceLevel({required this.level});
  final int level;

  @override
  Widget build(BuildContext context) {
    const heights = [
      [4.0, 4.0, 4.0, 4.0, 4.0],
      [6.0, 9.0, 12.0, 9.0, 6.0],
      [8.0, 13.0, 17.0, 13.0, 8.0],
      [10.0, 16.0, 22.0, 16.0, 10.0],
      [12.0, 20.0, 26.0, 20.0, 12.0],
    ];
    return AnimatedOpacity(
      key: const Key('guide-voice-level'),
      opacity: level == 0 ? 0 : 1,
      duration: const Duration(milliseconds: 200),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xB30F1014),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            for (final (i, h) in heights[level].indexed) ...[
              if (i > 0) const SizedBox(width: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 90),
                width: 4,
                height: h,
                decoration: BoxDecoration(
                  color: const Color(0xFFE9B872),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
