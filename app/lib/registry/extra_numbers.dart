/// A country's other emergency and help numbers, read from the registry's
/// source notes ("Coast guard – 118; Tourist police – 1155") so each can be
/// called with one tap and named in the traveler's language (GLB-02, SAF-01).
/// What cannot be read safely as one service and one number stays as the
/// source's own English text: a number is never guessed.
library;

/// The services the source notes name often enough to translate.
enum ExtraService {
  general,
  police,
  ambulance,
  fire,
  traffic,
  tourist,
  nonEmergency,
  municipal,
  coastGuard,
  sea,
  mountain,
  searchRescue,
  civil,
  gas,
  electricity,
  water,
  poison,
  road,
  children,
  crisis,
  violence,
  doctor,
  advice,
  forest,
  deaf,
  mobile,
}

// Order matters: the first match wins, so specific names come before the
// plain "police" or "fire" they contain.
final _patterns = <(RegExp, ExtraService)>[
  (RegExp(r'^(from )?mobile phones?$'), ExtraService.mobile),
  (RegExp(r'tourist|^travel hotline$'), ExtraService.tourist),
  (RegExp(r'deaf|^text ?phone$'), ExtraService.deaf),
  (RegExp(r'traffic|highway'), ExtraService.traffic),
  (
    RegExp(r'non.?emergency (police|number for the police)'),
    ExtraService.nonEmergency,
  ),
  (
    RegExp(r'^non.?emergency police$|^police \(non.?emergency\)$'),
    ExtraService.nonEmergency,
  ),
  (RegExp(r'municipal police|municipal guard'), ExtraService.municipal),
  (RegExp(r'coast ?guard'), ExtraService.coastGuard),
  (
    RegExp(r'(emergency at|rescue at) sea|maritime|sea rescue'),
    ExtraService.sea,
  ),
  (RegExp(r'mountain'), ExtraService.mountain),
  (RegExp(r'^(search (&|and) )?rescue$'), ExtraService.searchRescue),
  (
    RegExp(r'^civil (defen[cs]e|protection)$|^(for )?natural disasters$'),
    ExtraService.civil,
  ),
  (
    RegExp(
      r'^gas( emergency| leaks?| leakage| service| emergency and outages)?$',
    ),
    ExtraService.gas,
  ),
  (
    RegExp(
      r'^(electricity( emergency| failure| emergency and outages)?|power (outages?|cuts?))$',
    ),
    ExtraService.electricity,
  ),
  (RegExp(r'^water( emergency| failure)?$'), ExtraService.water),
  (
    RegExp(r'^poison (control|centre|center|information)$'),
    ExtraService.poison,
  ),
  (
    RegExp(r'^(road help|roadside assistance|road assistance)$'),
    ExtraService.road,
  ),
  (RegExp(r'child'), ExtraService.children),
  (
    RegExp(
      r'^(crisis hotline|suicide (hotline|prevention)|psychological support)$',
    ),
    ExtraService.crisis,
  ),
  (RegExp(r'^domestic violence( hotline)?$'), ExtraService.violence),
  (
    RegExp(
      r'^(doctors?( on call)?|non.?emergency (health( issues)?|medical advice)|health call cent(re|er))$',
    ),
    ExtraService.doctor,
  ),
  (
    RegExp(
      r'^(information about emergencies|emergency (advice|information)( line)?)$',
    ),
    ExtraService.advice,
  ),
  (RegExp(r'^forest fires?$'), ExtraService.forest),
  (
    RegExp(
      r'^(general )?emergenc(y|ies)( call| service)?$|^general emergencies$'
      r'|^li[fv]e.?saving services$',
    ),
    ExtraService.general,
  ),
  (
    RegExp(
      r'^((national|federal|civil|judiciary) )?police( hotline)?$|^(royal )?gendarm(e|erie)$',
    ),
    ExtraService.police,
  ),
  (RegExp(r'^ambulance$'), ExtraService.ambulance),
  (RegExp(r'^fire( brigade| department)?$'), ExtraService.fire),
];

ExtraService? serviceOf(String label) {
  // "Ambulance (SAMU)", "Bomberos (Fire)": the words in brackets explain.
  final l = label.trim().toLowerCase();
  final inner = RegExp(r'\(([^)]*)\)').firstMatch(l)?.group(1);
  final outer = l.replaceAll(RegExp(r'\s*\([^)]*\)'), '').trim();
  for (final candidate in [outer, ?inner]) {
    for (final (p, s) in _patterns) {
      if (p.hasMatch(candidate)) return s;
    }
  }
  return null;
}

/// One number: [service] when the app can name it, else the source's
/// [label] in English.  [dial] is what the phone dials.
/// [free]: the source says the call is free (true) or paid (false); null
/// when it does not say.
typedef ExtraNumber = ({
  ExtraService? service,
  String label,
  String shown,
  String dial,
  bool? free,
});

/// The numbers read from [notes] and the rest of the text, unchanged.
/// [cut]: the source was cut short, so more may follow the last number.
typedef ExtraNumbers = ({List<ExtraNumber> numbers, String? rest, bool cut});

// "Coast guard – 118", "Police - 101", "Non-emergency police – 059 133".
// A trailing "free call" or "pay call" (Japan's #7119 and #9110) is kept
// apart from the number, as whether the call is free.
final _item = RegExp(
  r'^([^\d–:]{2,60}?)\s+[–-]\s+([+#*]?\d[\d #*]{0,14}\d|\d{1,4})'
  r'(?:\s+(free|pay|toll[- ]free)\s+call)?$',
);
// The other way round: "111 – Child abuse".
final _reversed = RegExp(
  r'^([+#*]?\d[\d #*]{0,14}\d|\d{1,4})\s+[–-]\s+([^\d–:]{2,60})$',
);

ExtraNumbers extraNumbers(String? notes) {
  if (notes == null || notes.trim().isEmpty) {
    return (numbers: const [], rest: null, cut: false);
  }
  final numbers = <ExtraNumber>[];
  final rest = <String>[];
  final cut = notes.trimRight().endsWith('…');
  final body = cut
      ? notes.trimRight().substring(0, notes.trimRight().length - 1)
      : notes;
  for (final raw in body.split(
    RegExp(r';\s*|\.\s+(?=[A-Z])|,\s+(?=[A-Z][a-z])|,\s+(?=\d+\s+[–-]\s)'),
  )) {
    final item = raw.trim().replaceAll(RegExp(r'[.\s]+$'), '');
    if (item.isEmpty) continue;
    final m = _item.firstMatch(item);
    final r = m == null ? _reversed.firstMatch(item) : null;
    if (m == null && r == null) {
      rest.add(item);
      continue;
    }
    final label = (m?.group(1) ?? r!.group(2)!).trim();
    final shown = (m?.group(2) ?? r!.group(1)!).trim();
    numbers.add((
      service: serviceOf(label),
      label: label,
      shown: shown,
      dial: shown.replaceAll(RegExp(r'[^0-9+#*]'), ''),
      free: switch (m?.group(3)) {
        null => null,
        'pay' => false,
        _ => true,
      },
    ));
  }
  final text = rest.join('; ');
  return (
    numbers: numbers,
    // A source cut short after its last number leaves no English text to
    // show; [cut] still says more may follow.
    rest: text.isEmpty ? null : (cut ? '$text …' : text),
    cut: cut,
  );
}
