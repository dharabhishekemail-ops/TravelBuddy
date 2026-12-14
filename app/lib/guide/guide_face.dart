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
    for (final a in talking ? assets : stillAssets) {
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
  Widget build(BuildContext context) => widget.appearance.build(
    context,
    _still ? Viseme.rest : widget.mouth,
    _eyesClosed,
  );
}
