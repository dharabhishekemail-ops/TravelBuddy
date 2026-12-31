import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../theme/tb_layout.dart';
import '../l10n/app_localizations.dart';
import 'guide_name.dart';
import '../theme/tb_theme.dart';
import 'guide_face.dart';
import 'guide_voice.dart';
import '../core/action_registry.dart';
import 'conversation_screen.dart';
import 'lina_call.dart';
import 'live_guide_voice.dart';
import 'visemes.dart';
import 'guide_profile.dart';
import 'guide_profile_screen.dart';
import '../settings/app_settings.dart';

Route<void>? _guideRoute;

/// Opens the guide preview once: a second tap while it opens, or while it is
/// shown, does nothing.  Once its page is closed it can open again at once.
Future<void> openGuide(BuildContext context) async {
  final open = _guideRoute;
  if (open != null && open.isActive) return;
  final route = MaterialPageRoute<void>(builder: (_) => const GuideScreen());
  _guideRoute = route;
  try {
    await Navigator.of(context).push(route);
  } finally {
    if (identical(_guideRoute, route)) _guideRoute = null;
  }
}

/// True for the guide's own page while it is open.
bool isGuideRoute(Route<dynamic> route) => identical(route, _guideRoute);

/// Speech-engine language tags to try for the app's [locale], best first.
/// Phones name Chinese voices by region (zh-TW, zh-HK, zh-CN), not by script.
List<String> speechTagsFor(Locale locale) {
  final tag = locale.toLanguageTag();
  if (locale.languageCode == 'zh') {
    // Region voices first: a bare "zh" can match any Chinese voice,
    // Cantonese included.
    return locale.scriptCode == 'Hant'
        ? ['zh-TW', 'zh-HK', tag]
        : ['zh-CN', 'zh-Hans', tag];
  }
  return [tag];
}

/// The guide preview (WP-28, HUM-01): the guide says hello in the app's
/// language with its lips moving to the words, captions always on.  The face
/// is the AI-made guide portrait; conversation arrives with WP-11, which the
/// screen says.
class GuideScreen extends StatefulWidget {
  const GuideScreen({
    super.key,
    this.voice,
    this.clock = DateTime.now,
    this.appearance = const PhotoAppearance(),
  });

  /// Overridable for tests; the phone's speech engine by default.
  final GuideVoice? voice;
  final DateTime Function() clock;

  /// How the guide looks: the guide portrait by default.
  final GuideAppearance appearance;

  @override
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen> {
  // Made on first use: Lina's live voice where the app set one up and the
  // page has the app's actions, else the phone's voice.
  GuideVoice? _made;
  GuideVoice get _voice =>
      _made ??= widget.voice ?? _liveVoice() ?? sharedGuideVoice;

  GuideVoice? _liveVoice() {
    final make = liveGuideVoiceFor;
    final scope = context.getInheritedWidgetOfExactType<ActionScope>();
    return make == null || scope == null ? null : make(scope.registry);
  }

  final _timeline = VisemeTimeline();
  Timer? _frames;
  bool _speaking = false;
  String? _spoken;
  int _wordStart = 0;
  int _wordEnd = 0;
  bool _fellBack = false;

  // Some phones' voices never report which word they are saying.  If none is
  // reported soon after speech starts, the face follows an estimate of the
  // words' timing instead of staying still while the voice talks.
  static const _waitForWords = Duration(milliseconds: 700);
  Timer? _estimateAfter;
  bool _heardWord = false;
  DateTime? _estimateFrom;
  List<TimedWord> _estimate = const [];
  int _estimatedWord = -1;
  bool _noVoice = false;
  bool _starting = false;
  bool _closed = false;
  // Talking with Lina is offered while the server has live conversation on;
  // her video face joins it while the server has the face on.
  bool _canTalk = false;
  bool _withFace = false;

  @override
  void initState() {
    super.initState();
    final config = linaConfig;
    if (config != null) {
      unawaited(
        config().then((c) {
          if (!_closed && mounted && c.enabled) {
            setState(() {
              _canTalk = true;
              _withFace = c.faceEnabled;
            });
          }
        }, onError: (Object _) {}),
      );
    }
  }

  @override
  void dispose() {
    // Set first: stopping the voice reports "done" at once, and nothing may
    // update this screen while it is being closed.
    _closed = true;
    _frames?.cancel();
    _estimateAfter?.cancel();
    final voice = _made;
    if (voice is LiveGuideVoice) {
      unawaited(voice.close().catchError((Object _) {}));
    } else if (_speaking && voice != null) {
      unawaited(voice.stop().catchError((Object _) {}));
    }
    super.dispose();
  }

  void _done() {
    if (_closed || !mounted) return;
    _frames?.cancel();
    _frames = null;
    _estimateAfter?.cancel();
    _estimateFrom = null;
    _timeline.stop();
    setState(() {
      _speaking = false;
      _wordStart = _wordEnd = 0;
    });
  }

  Future<void> _hear() async {
    // A second tap while the first is setting up does nothing.
    if (_starting || _speaking) return;
    _starting = true;
    try {
      await _hearOnce();
    } finally {
      _starting = false;
    }
  }

  Future<void> _hearOnce() async {
    final locale = Localizations.localeOf(context);
    final still = MediaQuery.disableAnimationsOf(context);
    final profile = GuideProfileScope.maybeOf(context);
    var text = guideGreetingFor(
      AppLocalizations.of(context),
      guideNameOf(context),
      profile?.callMe,
    );
    String? tag;
    for (final candidate in speechTagsFor(locale)) {
      if (await _voice.canSpeak(candidate)) {
        tag = candidate;
        break;
      }
    }
    var canSpeak = tag != null;
    var fellBack = false;
    // A phone without this language's voice speaks English and says so; one
    // with no voice at all says that instead and only shows the words.
    if (!canSpeak) {
      canSpeak = await _voice.canSpeak('en-US');
      fellBack = canSpeak && locale.languageCode != 'en';
      tag = 'en-US';
      text = guideGreetingFor(
        lookupAppLocalizations(const Locale('en')),
        profile?.name ?? guideName(const Locale('en')),
        profile?.callMe,
      );
    }
    if (_closed || !mounted) return;
    if (!canSpeak) {
      setState(() {
        _noVoice = true;
        _fellBack = false;
      });
      return;
    }
    setState(() {
      _noVoice = false;
      _fellBack = fellBack;
      _speaking = true;
      _spoken = text;
    });
    // Repaints the mouth about 30 times a second, only while speaking, and
    // not at all with reduced motion: the face then holds still and the word
    // callbacks refresh the caption.
    _frames?.cancel();
    _frames = still
        ? null
        : Timer.periodic(const Duration(milliseconds: 33), (_) {
            if (!_closed && mounted) setState(_followEstimate);
          });
    _heardWord = false;
    _estimateFrom = null;
    _estimatedWord = -1;
    _estimate = estimateWords(text);
    _estimateAfter?.cancel();
    _estimateAfter = still
        ? null
        : Timer(_waitForWords, () {
            if (!_heardWord && _speaking && !_closed) {
              _estimateFrom = widget.clock().subtract(_waitForWords);
            }
          });
    await _voice.speak(
      text,
      tag,
      onWord: (start, end) {
        if (_closed || !mounted) return;
        if (start < 0 || end > text.length || start >= end) return;
        // Real word timings: the estimate is not needed.
        _heardWord = true;
        _estimateFrom = null;
        _timeline.startWord(text.substring(start, end), widget.clock());
        setState(() {
          _wordStart = start;
          _wordEnd = end;
        });
      },
      onDone: _done,
    );
  }

  /// With no word timings from the voice, moves the mouth and the caption to
  /// the word expected at this moment.
  void _followEstimate() {
    final from = _estimateFrom;
    final text = _spoken;
    if (from == null || text == null || !_speaking) return;
    final elapsed = widget.clock().difference(from);
    var i = -1;
    for (var k = 0; k < _estimate.length; k++) {
      if (_estimate[k].at <= elapsed) i = k;
    }
    if (i < 0 || i == _estimatedWord) return;
    _estimatedWord = i;
    final w = _estimate[i];
    _timeline.startWord(
      text.substring(w.start, w.end),
      from.add(w.at),
      length: w.length,
    );
    _wordStart = w.start;
    _wordEnd = w.end;
  }

  Future<void> _stop() async {
    try {
      await _voice.stop();
    } catch (_) {
      // Nothing more to stop.
    }
    _done();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final text =
        _spoken ??
        guideGreetingFor(
          l,
          guideNameOf(context),
          GuideProfileScope.maybeOf(context)?.callMe,
        );
    final highlight = _speaking && _wordEnd > _wordStart;
    return Scaffold(
      appBar: AppBar(
        title: PageTitle(guideNameOf(context)),
        actions: [
          if (GuideProfileScope.maybeOf(context) != null)
            IconButton(
              key: const Key('guide-profile'),
              tooltip: l.linaAndYou(guideNameOf(context)),
              icon: const Icon(Icons.tune),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const GuideProfileScreen(),
                ),
              ),
            ),
        ],
      ),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: AspectRatio(
                aspectRatio: 1,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ColoredBox(
                        color: theme.colorScheme.surfaceContainer,
                        child: GuideFace(
                          key: const Key('guide-face'),
                          mouth: _timeline.at(widget.clock()),
                          appearance: widget.appearance,
                          talking: true,
                        ),
                      ),
                    ),
                    PositionedDirectional(
                      start: 14,
                      top: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: TbColors.night.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 7,
                              height: 7,
                              decoration: const BoxDecoration(
                                color: TbColors.sunset,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '${guideNameOf(context)} · ${l.aiGuideLabel}',
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: TbColors.text,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: TbSpace.section),
            // The caption: Lina's words, large enough for any reader but not a
            // poster (titleLarge, capped at 1.4x of the phone's text size).
            Text.rich(
              key: const Key('guide-caption'),
              textScaler: headingScaler(context),
              TextSpan(
                style: theme.textTheme.titleLarge,
                children: highlight
                    ? [
                        TextSpan(text: text.substring(0, _wordStart)),
                        TextSpan(
                          text: text.substring(_wordStart, _wordEnd),
                          style: const TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: TbColors.sunset,
                            decorationThickness: 2,
                          ),
                        ),
                        TextSpan(text: text.substring(_wordEnd)),
                      ]
                    : [TextSpan(text: text)],
              ),
            ),
            if (_noVoice)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  l.guideNoVoice,
                  key: const Key('guide-no-voice'),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            if (_fellBack)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  l.guideVoiceFallback,
                  key: const Key('guide-fallback'),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            const SizedBox(height: 20),
            FilledButton.icon(
              key: const Key('guide-hear'),
              icon: Icon(_speaking ? Icons.stop : Icons.volume_up_outlined),
              label: Text(_speaking ? l.guideStop : l.guideHear),
              onPressed: _speaking ? _stop : _hear,
            ),
            if (_canTalk && linaServer != null) ...[
              const SizedBox(height: TbSpace.gap),
              OutlinedButton.icon(
                key: const Key('guide-talk'),
                icon: const Icon(Icons.mic_none),
                label: Text(l.convTalk(guideNameOf(context))),
                onPressed: () {
                  if (_speaking) unawaited(_stop());
                  // Across screens: it goes on while Lina shows a screen.
                  openConversation(
                    context,
                    worker: linaServer!,
                    withFace:
                        _withFace &&
                        (SettingsScope.maybeOf(context)?.videoFace ?? true),
                  );
                },
              ),
              // The face can be switched off: her voice then plays straight
              // from the phone, sooner and smoother on a weak connection.
              if (_withFace && SettingsScope.maybeOf(context) != null)
                SwitchListTile(
                  key: const Key('guide-video-face'),
                  contentPadding: EdgeInsets.zero,
                  title: Text(l.guideVideoFace(guideNameOf(context))),
                  subtitle: Text(l.guideVideoFaceHint),
                  value: SettingsScope.maybeOf(context)!.videoFace,
                  onChanged: (v) =>
                      SettingsScope.maybeOf(context)!.setVideoFace(v),
                ),
            ],
            const SizedBox(height: 16),
            Text(
              l.guideVoiceNote(guideNameOf(context)),
              key: const Key('guide-note'),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
