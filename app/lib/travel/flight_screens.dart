/// Lina books flights (WP-39): search, options, review and book, booked.
///
/// The same screens whether the traveler taps or Lina asks (HUM-03).  Prices
/// are the provider's, shown as they came; the fare is checked again before
/// the review and booked only at the price on screen, only on the
/// traveler's tap.  Off unless the server has a travel provider
/// ([flightSupply]); the trip page then keeps its Google Flights hand-off.
library;

import '../core/done_typing.dart';

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;
import 'package:material_ui/material_ui.dart';

import '../core/action_registry.dart';
import '../l10n/app_localizations.dart';
import '../screens/trip_screen.dart' show openBookingLink;
import '../theme/tb_fit.dart';
import '../theme/tb_layout.dart';
import '../widgets/tb_notice.dart';
import '../widgets/tb_page.dart';
import '../widgets/tb_rows.dart';
import '../wallet/wallet_book.dart' show BookingOrder, WalletScope;
import 'flights.dart';
import 'stays.dart';

part 'stay_screens.dart';

// ---- formatting -------------------------------------------------------------------------------

/// The provider's amount in its currency, in the app's language; the digits
/// it sent are kept.
String formatMoney(Money m, String localeTag) {
  final dot = m.amount.indexOf('.');
  final digits = dot < 0 ? 0 : m.amount.length - dot - 1;
  for (final locale in [localeTag.replaceAll('-', '_'), 'en']) {
    try {
      return NumberFormat.simpleCurrency(
        locale: locale,
        name: m.currency,
        decimalDigits: digits,
      ).format(m.value);
    } on Object {
      // A locale intl does not know: English formatting.
    }
  }
  return '${m.currency} ${m.amount}';
}

String flightDuration(int minutes, AppLocalizations l) => minutes < 60
    ? l.dirMinutes(minutes)
    : minutes % 60 == 0
    ? l.flightsHours(minutes ~/ 60)
    : l.dirHoursMinutes(minutes ~/ 60, minutes % 60);

String _day(DateTime d, String localeTag) {
  for (final locale in [localeTag.replaceAll('-', '_'), 'en']) {
    try {
      return DateFormat.MMMEd(locale).format(d);
    } on Object {
      // fall through
    }
  }
  return FlightSearch.day(d);
}

String _tag(BuildContext context) =>
    Localizations.localeOf(context).toLanguageTag();

String _placeName(FlightPlace p) =>
    p.city ?? (p.name.isEmpty ? p.code : p.name);

/// Google Flights with this search filled in: the hand-off when booking in
/// the app is not open.
Uri googleFlightsFor(FlightSearch s, String localeTag) {
  final q = StringBuffer(
    'Flights from ${s.from.code} to ${s.to.code} on ${FlightSearch.day(s.date)}',
  );
  if (s.returnDate case final r?) q.write(' through ${FlightSearch.day(r)}');
  return Uri.https('www.google.com', '/travel/flights', {
    'q': q.toString(),
    'hl': localeTag.split(RegExp('[-_]')).first,
  });
}

/// What the last search found: Lina's search and the traveler's share it.
class FlightState extends ChangeNotifier {
  FlightSearch? search;
  FlightResults? results;

  void set(FlightSearch s, FlightResults r) {
    search = s;
    results = r;
    notifyListeners();
  }

  FlightOffer? offer(String id) {
    for (final o in results?.offers ?? const <FlightOffer>[]) {
      if (o.id == id) return o;
    }
    return null;
  }
}

final flightState = FlightState();

String troubleText(FlightTrouble t, AppLocalizations l) => switch (t) {
  FlightTrouble.off => l.flightsOff,
  FlightTrouble.bookingOff => l.flightsBookingOff,
  FlightTrouble.limit => l.flightsLimit,
  FlightTrouble.offline => l.flightsOffline,
  FlightTrouble.offerGone => l.flightsOfferGone,
  FlightTrouble.priceChanged => l.flightsOfferGone,
  FlightTrouble.refused => l.flightsRefused,
  FlightTrouble.unconfirmed => l.flightsUnconfirmed,
};

// ---- search ---------------------------------------------------------------------------------

/// "[from] → [to]", read in the page's direction: in Arabic the origin
/// is on the right and the arrow points left, as the route line below it
/// (place names in Latin letters would otherwise run left to right).
String routeText(BuildContext context, String from, String to) =>
    Directionality.of(context) == TextDirection.rtl
    ? '$from\u200F ← \u200F$to'
    : '$from → $to';

class FlightSearchScreen extends StatefulWidget {
  const FlightSearchScreen({
    super.key,
    this.to,
    this.date,
    this.returnDate,
    this.adults = 1,
    this.childAges = const [],
  });

  /// Filled in from a trip where known.
  final FlightPlace? to;
  final DateTime? date;
  final DateTime? returnDate;
  final int adults;
  final List<int> childAges;

  @override
  State<FlightSearchScreen> createState() => _FlightSearchScreenState();
}

class _FlightSearchScreenState extends State<FlightSearchScreen> {
  FlightPlace? _from;
  FlightPlace? _to;
  late DateTime _date;
  DateTime? _return;
  int _adults = 1;
  final List<int> _children = [];
  Cabin _cabin = Cabin.economy;
  bool _nonstop = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final today = _today();
    _to = widget.to;
    final d = widget.date;
    _date = d != null && !d.isBefore(today)
        ? d
        : today.add(const Duration(days: 14));
    final r = widget.returnDate;
    _return = r != null && !r.isBefore(_date) ? r : null;
    // The trip's party, within what one booking takes (nine people).
    _adults = widget.adults.clamp(1, 9);
    _children.addAll(widget.childAges.take(9 - _adults));
  }

  static DateTime _today() {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day);
  }

  Future<void> _pickPlace(bool from) async {
    final got = await Navigator.of(context).push<FlightPlace>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => FlightPlacePicker(from: from),
      ),
    );
    if (got == null || !mounted) return;
    setState(() {
      if (from) {
        _from = got;
      } else {
        _to = got;
      }
      _error = null;
    });
  }

  Future<void> _pickDate(bool back) async {
    final first = back ? _date : _today();
    doneTyping();

    final got = await showDatePicker(
      context: context,
      firstDate: first,
      lastDate: _today().add(const Duration(days: 360)),
      initialDate: back ? (_return ?? _date) : _date,
    );
    if (got == null || !mounted) return;
    setState(() {
      if (back) {
        _return = got;
      } else {
        _date = got;
        if (_return case final r? when r.isBefore(got)) _return = got;
      }
    });
  }

  void _search() {
    final from = _from;
    final to = _to;
    final l = AppLocalizations.of(context);
    if (from == null || to == null || from.code == to.code) {
      setState(() => _error = l.flightsNeedPlaces);
      return;
    }
    final s = FlightSearch(
      from: from,
      to: to,
      date: _date,
      returnDate: _return,
      adults: _adults,
      childAges: List.of(_children),
      cabin: _cabin,
      nonstop: _nonstop,
    );
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => FlightResultsScreen(search: s)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final tag = _tag(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    Widget place(bool from) {
      final p = from ? _from : _to;
      return TbRow(
        key: Key(from ? 'flights-from' : 'flights-to'),
        icon: from ? Icons.flight_takeoff : Icons.flight_land,
        title: p?.label ?? l.flightsChoosePlace,
        subtitle: from ? l.flightsFrom : l.flightsTo,
        onTap: () => _pickPlace(from),
      );
    }

    return Scaffold(
      appBar: AppBar(title: PageTitle(l.flightsTitle)),
      bottomNavigationBar: TbBottomAction(
        buttonKey: const Key('flights-search'),
        icon: Icons.search,
        label: l.flightsSearch,
        onPressed: _search,
      ),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            if (_error case final e?) ...[
              TbNotice(
                message: e,
                messageKey: const Key('flights-error'),
                tone: TbNoticeTone.error,
              ),
              const SizedBox(height: TbSpace.gap),
            ],
            Stack(
              children: [
                TbRowGroup(children: [place(true), place(false)]),
                PositionedDirectional(
                  end: 48,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: IconButton.filledTonal(
                      key: const Key('flights-swap'),
                      tooltip: l.flightsSwap,
                      icon: const Icon(Icons.swap_vert),
                      onPressed: () => setState(() {
                        final f = _from;
                        _from = _to;
                        _to = f;
                      }),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: TbSpace.section),
            TbSectionLabel(l.flightsDates),
            TbRowGroup(
              children: [
                TbRow(
                  key: const Key('flights-date'),
                  icon: Icons.event_outlined,
                  title: _day(_date, tag),
                  subtitle: l.flightsDepart,
                  onTap: () => _pickDate(false),
                ),
                if (_return case final r?)
                  Row(
                    children: [
                      Expanded(
                        child: TbRow(
                          key: const Key('flights-return'),
                          icon: Icons.event_repeat_outlined,
                          title: _day(r, tag),
                          subtitle: l.flightsReturn,
                          onTap: () => _pickDate(true),
                        ),
                      ),
                      IconButton(
                        key: const Key('flights-one-way'),
                        tooltip: l.flightsOneWay,
                        icon: const Icon(Icons.close),
                        onPressed: () => setState(() => _return = null),
                      ),
                      const SizedBox(width: 4),
                    ],
                  )
                else
                  TbRow(
                    key: const Key('flights-add-return'),
                    icon: Icons.add,
                    title: l.flightsAddReturn,
                    onTap: () => _pickDate(true),
                  ),
              ],
            ),
            const SizedBox(height: TbSpace.section),
            TbSectionLabel(l.flightsWho),
            TbRowGroup(
              children: [
                _Stepper(
                  keyName: 'flights-adults',
                  label: l.flightsAdults,
                  value: _adults,
                  min: 1,
                  max: 9 - _children.length,
                  onChanged: (v) => setState(() => _adults = v),
                ),
                for (var i = 0; i < _children.length; i++)
                  _ChildAge(
                    key: Key('flights-child-$i'),
                    label: l.flightsChildAge(i + 1),
                    age: _children[i],
                    onChanged: (v) => setState(() => _children[i] = v),
                    onRemove: () => setState(() => _children.removeAt(i)),
                  ),
                if (_adults + _children.length < 9)
                  TbRow(
                    key: const Key('flights-add-child'),
                    icon: Icons.child_care_outlined,
                    title: l.flightsAddChild,
                    onTap: () => setState(() => _children.add(8)),
                  ),
              ],
            ),
            const SizedBox(height: TbSpace.section),
            TbSectionLabel(l.flightsCabin),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final c in Cabin.values)
                  ChoiceChip(
                    key: Key('flights-cabin-${c.name}'),
                    label: TbChipLabel(switch (c) {
                      Cabin.economy => l.flightsCabinEconomy,
                      Cabin.premiumEconomy => l.flightsCabinPremium,
                      Cabin.business => l.flightsCabinBusiness,
                      Cabin.first => l.flightsCabinFirst,
                    }, maxWidth: tbChipRowWidth(context)),
                    selected: _cabin == c,
                    onSelected: (_) => setState(() => _cabin = c),
                  ),
              ],
            ),
            const SizedBox(height: TbSpace.section),
            TbRowGroup(
              children: [
                TbSwitchRow(
                  key: const Key('flights-nonstop'),
                  icon: Icons.trending_flat,
                  title: l.flightsNonstop,
                  value: _nonstop,
                  onChanged: (v) => setState(() => _nonstop = v),
                ),
              ],
            ),
            const SizedBox(height: TbSpace.gap),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                l.flightsPaidToProvider,
                style: theme.textTheme.bodySmall?.copyWith(color: muted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper({
    required this.keyName,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });
  final String keyName;
  final String label;
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: TbSpace.card,
        vertical: 8,
      ),
      child: Row(
        children: [
          Expanded(
            child: FitWordsText(label, style: theme.textTheme.titleMedium),
          ),
          IconButton.outlined(
            key: Key('$keyName-less'),
            // Read out with what it changes: "Adults: remove one".
            tooltip: '$label: ${AppLocalizations.of(context).stepperLess}',
            icon: const Icon(Icons.remove),
            onPressed: value > min ? () => onChanged(value - 1) : null,
          ),
          SizedBox(
            width: 40,
            child: Text(
              '$value',
              key: Key('$keyName-count'),
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
          ),
          IconButton.outlined(
            key: Key('$keyName-more'),
            tooltip: '$label: ${AppLocalizations.of(context).stepperMore}',
            icon: const Icon(Icons.add),
            onPressed: value < max ? () => onChanged(value + 1) : null,
          ),
        ],
      ),
    );
  }
}

class _ChildAge extends StatelessWidget {
  const _ChildAge({
    super.key,
    required this.label,
    required this.age,
    required this.onChanged,
    required this.onRemove,
  });
  final String label;
  final int age;
  final ValueChanged<int> onChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: TbSpace.card,
        end: 4,
        top: 4,
        bottom: 4,
      ),
      child: Row(
        children: [
          Expanded(
            child: FitWordsText(label, style: theme.textTheme.titleMedium),
          ),
          DropdownButton<int>(
            value: age,
            underline: const SizedBox.shrink(),
            items: [
              for (var a = 0; a <= 17; a++)
                DropdownMenuItem(value: a, child: Text('$a')),
            ],
            onChanged: (v) => v == null ? null : onChanged(v),
          ),
          IconButton(
            tooltip: l.flightsRemoveChild,
            icon: const Icon(Icons.close),
            onPressed: onRemove,
          ),
        ],
      ),
    );
  }
}

/// An airport or a city, found as the traveler types.
class FlightPlacePicker extends StatefulWidget {
  const FlightPlacePicker({super.key, required this.from, this.stays = false});
  final bool from;

  /// Picking where to stay: the hotel supply's places, each with a point.
  final bool stays;

  @override
  State<FlightPlacePicker> createState() => _FlightPlacePickerState();
}

class _FlightPlacePickerState extends State<FlightPlacePicker> {
  final _query = TextEditingController();
  Timer? _wait;
  List<FlightPlace> _found = const [];
  bool _looking = false;
  FlightTrouble? _trouble;
  int _asked = 0;

  @override
  void dispose() {
    _wait?.cancel();
    _query.dispose();
    super.dispose();
  }

  void _changed(String q) {
    _wait?.cancel();
    final text = q.trim();
    if (text.length < 2) {
      setState(() {
        _found = const [];
        _looking = false;
        _trouble = null;
      });
      return;
    }
    _wait = Timer(const Duration(milliseconds: 300), () => _look(text));
  }

  Future<void> _look(String q) async {
    final Future<List<FlightPlace>> Function(String)? lookup = widget.stays
        ? staySupply?.places
        : flightSupply?.places;
    if (lookup == null) return;
    final asked = ++_asked;
    setState(() => _looking = true);
    try {
      final got = await lookup(q);
      if (!mounted || asked != _asked) return;
      setState(() {
        _found = got;
        _looking = false;
        _trouble = null;
      });
    } on FlightRefused catch (e) {
      if (!mounted || asked != _asked) return;
      setState(() {
        _looking = false;
        _trouble = e.trouble;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final q = _query.text.trim();
    return Scaffold(
      appBar: AppBar(
        title: PageTitle(
          widget.stays
              ? l.staysWhere
              : widget.from
              ? l.flightsFrom
              : l.flightsTo,
        ),
      ),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            TextField(
              key: const Key('flights-place-query'),
              controller: _query,
              autofocus: true,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: l.flightsPlaceHint,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _looking
                    ? const Padding(
                        padding: EdgeInsets.all(14),
                        child: SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    : null,
              ),
              onChanged: _changed,
            ),
            const SizedBox(height: TbSpace.gap),
            if (_trouble case final t?)
              TbNotice(message: troubleText(t, l), tone: TbNoticeTone.error)
            else if (_found.isNotEmpty)
              TbRowGroup(
                children: [
                  for (final p in _found)
                    TbRow(
                      key: Key('flights-place-${p.code}'),
                      icon: p.isCity
                          ? Icons.location_city_outlined
                          : Icons.local_airport_outlined,
                      title: p.name,
                      subtitle: [
                        if (p.city case final c? when c != p.name) c,
                        ?p.country,
                        p.code,
                      ].join(kDotSeparator),
                      onTap: () => Navigator.of(context).pop(p),
                    ),
                ],
              )
            else if (q.length >= 2 && !_looking)
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  l.flightsPlaceNone,
                  key: const Key('flights-place-none'),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ---- results --------------------------------------------------------------------------------

enum FlightSort { cheapest, fastest, earliest }

class FlightResultsScreen extends StatefulWidget {
  const FlightResultsScreen({super.key, required this.search, this.found});
  final FlightSearch search;

  /// Already found (Lina searched); otherwise searched here.
  final FlightResults? found;

  @override
  State<FlightResultsScreen> createState() => _FlightResultsScreenState();
}

class _FlightResultsScreenState extends State<FlightResultsScreen> {
  FlightResults? _results;
  FlightTrouble? _trouble;
  FlightSort _sort = FlightSort.cheapest;
  bool _nonstopOnly = false;

  @override
  void initState() {
    super.initState();
    _nonstopOnly = widget.search.nonstop;
    if (widget.found case final f?) {
      _results = f;
    } else {
      unawaited(_run());
    }
  }

  Future<void> _run() async {
    final supply = flightSupply;
    setState(() {
      _results = null;
      _trouble = null;
    });
    if (supply == null) {
      setState(() => _trouble = FlightTrouble.off);
      return;
    }
    try {
      final r = await supply.search(widget.search);
      flightState.set(widget.search, r);
      if (mounted) setState(() => _results = r);
    } on FlightRefused catch (e) {
      if (mounted) setState(() => _trouble = e.trouble);
    }
  }

  List<FlightOffer> _shown(List<FlightOffer> all) {
    final list = [
      for (final o in all)
        if (!_nonstopOnly || o.stops == 0) o,
    ];
    switch (_sort) {
      case FlightSort.cheapest:
        list.sort((a, b) => a.total.value.compareTo(b.total.value));
      case FlightSort.fastest:
        list.sort((a, b) => a.minutes.compareTo(b.minutes));
      case FlightSort.earliest:
        list.sort(
          (a, b) => a.slices.first.departAt.minutes.compareTo(
            b.slices.first.departAt.minutes,
          ),
        );
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final s = widget.search;
    final tag = _tag(context);
    final results = _results;
    final trouble = _trouble;
    String whole(String t) => t.replaceAll(' ', '\u00A0');
    final head = [
      whole(_day(s.date, tag)),
      if (s.returnDate case final r?) whole(_day(r, tag)),
      whole(l.flightsTravelers(s.travelers)),
    ].join(kDotSeparator);
    final children = <Widget>[
      Text(
        head,
        key: const Key('flights-summary'),
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      const SizedBox(height: TbSpace.gap),
    ];
    if (trouble != null) {
      children.add(
        TbNotice(
          message: troubleText(trouble, l),
          messageKey: const Key('flights-trouble'),
          tone: TbNoticeTone.error,
          actionLabel: trouble == FlightTrouble.off
              ? l.flightsOpenGoogle
              : trouble == FlightTrouble.limit
              ? null
              : l.flightsRetry,
          actionIcon: trouble == FlightTrouble.off
              ? Icons.open_in_new
              : Icons.refresh,
          actionKey: const Key('flights-trouble-action'),
          onAction: () => trouble == FlightTrouble.off
              ? openBookingLink(googleFlightsFor(s, tag))
              : _run(),
        ),
      );
    } else if (results == null) {
      children.add(
        Padding(
          key: const Key('flights-searching'),
          padding: const EdgeInsets.symmetric(vertical: 48),
          child: Column(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: TbSpace.card),
              BalancedText(
                l.flightsSearching,
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      );
    } else {
      if (results.test) {
        children.addAll([
          TbNotice(
            message: l.flightsTestMode,
            messageKey: const Key('flights-test-mode'),
            icon: Icons.science_outlined,
            tone: TbNoticeTone.caution,
          ),
          const SizedBox(height: TbSpace.gap),
        ]);
      }
      children.add(
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final o in FlightSort.values)
              ChoiceChip(
                key: Key('flights-sort-${o.name}'),
                label: TbChipLabel(switch (o) {
                  FlightSort.cheapest => l.flightsSortCheapest,
                  FlightSort.fastest => l.flightsSortFastest,
                  FlightSort.earliest => l.flightsSortEarliest,
                }, maxWidth: tbChipRowWidth(context)),
                selected: _sort == o,
                onSelected: (_) => setState(() => _sort = o),
              ),
            FilterChip(
              key: const Key('flights-filter-nonstop'),
              label: TbChipLabel(
                l.flightsNonstop,
                maxWidth: tbChipRowWidth(context),
              ),
              selected: _nonstopOnly,
              onSelected: (v) => setState(() => _nonstopOnly = v),
            ),
          ],
        ),
      );
      children.add(const SizedBox(height: TbSpace.card));
      final shown = _shown(results.offers);
      if (shown.isEmpty) {
        children.add(
          TbEmptyState(
            key: const Key('flights-none'),
            icon: Icons.flight_outlined,
            title: l.flightsNone,
            body: l.flightsNoneHint,
          ),
        );
      } else {
        for (final o in shown) {
          children
            ..add(
              FlightOfferCard(
                offer: o,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => FlightCheckoutScreen(offer: o, search: s),
                  ),
                ),
              ),
            )
            ..add(const SizedBox(height: TbSpace.gap));
        }
      }
    }
    return Scaffold(
      appBar: AppBar(
        title: PageTitle(
          routeText(context, _placeName(s.from), _placeName(s.to)),
        ),
      ),
      body: PageColumn(
        child: RefreshIndicator(
          onRefresh: _run,
          child: ListView(padding: kPagePadding, children: children),
        ),
      ),
    );
  }
}

/// One offer: the airline, each way's times and stops, the bags and rules,
/// and the total.
class FlightOfferCard extends StatelessWidget {
  const FlightOfferCard({super.key, required this.offer, this.onTap});
  final FlightOffer offer;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final tag = _tag(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    return Material(
      key: Key('flight-offer-${offer.id}'),
      color: theme.colorScheme.surfaceContainer,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(TbSpace.card),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Side by side when both fit; with large text the price
              // moves under the airline rather than break its name.
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 4,
                children: [
                  Text(offer.airline, style: theme.textTheme.titleSmall),
                  Text(
                    formatMoney(offer.total, tag),
                    key: Key('flight-price-${offer.id}'),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontVariations: const [FontVariation('wght', 700)],
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
              for (final s in offer.slices) ...[
                const SizedBox(height: 12),
                SliceLine(slice: s),
              ],
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 4,
                children: [
                  _Fact(
                    icon: Icons.luggage_outlined,
                    text: l.flightsCheckedBags(offer.checkedBags),
                  ),
                  if (offer.refundable case final r?)
                    _Fact(
                      icon: r
                          ? Icons.currency_exchange
                          : Icons.money_off_outlined,
                      text: r ? l.flightsRefundable : l.flightsNotRefundable,
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                l.flightsTotalIncluded,
                style: theme.textTheme.bodySmall?.copyWith(color: muted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: muted),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            text,
            style: theme.textTheme.bodySmall?.copyWith(color: muted),
          ),
        ),
      ],
    );
  }
}

/// One way of a trip: leaves, arrives, how long, how many stops.  At large
/// text on a narrow phone it stacks instead of squeezing.
class SliceLine extends StatelessWidget {
  const SliceLine({super.key, required this.slice});
  final FlightSlice slice;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final scaler = MediaQuery.textScalerOf(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final time = theme.textTheme.titleLarge?.copyWith(
      fontWeight: FontWeight.w600,
      fontVariations: const [FontVariation('wght', 600)],
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final code = theme.textTheme.bodySmall?.copyWith(color: muted);
    final shift = slice.dayShift;
    final stops = slice.stops == 0
        ? l.flightsNonstopLabel
        : [
            l.flightsStops(slice.stops),
            for (final g in slice.segments.skip(1)) g.from.code,
          ].join(kDotSeparator);
    final middle = [
      if (slice.minutes case final m? when m > 0) flightDuration(m, l),
      stops,
    ].join(kDotSeparator);
    Widget end(FlightClock t, FlightPlace p, {bool arrive = false}) => Column(
      crossAxisAlignment: arrive
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text.rich(
          TextSpan(
            text: t.hhmm,
            children: [
              if (arrive && shift > 0)
                TextSpan(
                  text: ' +$shift',
                  style: theme.textTheme.labelSmall?.copyWith(color: muted),
                ),
            ],
          ),
          style: time,
        ),
        Text(p.code, style: code),
      ],
    );
    return LayoutBuilder(
      builder: (context, box) {
        final timeWidth = scaler.scale(time?.fontSize ?? 22) * 3;
        if (box.maxWidth < timeWidth * 3) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Each end reads left to right ("07:30 DAC"); the ends and
              // the arrow follow the page, so in Arabic the origin is on
              // the right, as on the route line.
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                children: [
                  Text(
                    '${slice.departAt.hhmm} ${slice.from.code}',
                    textDirection: TextDirection.ltr,
                    style: time,
                  ),
                  Icon(
                    Icons.arrow_forward,
                    size: scaler.scale((time?.fontSize ?? 22) * 0.8),
                    color: time?.color,
                  ),
                  Text(
                    '${slice.arriveAt.hhmm}${shift > 0 ? ' +$shift' : ''} '
                    '${slice.to.code}',
                    textDirection: TextDirection.ltr,
                    style: time,
                  ),
                ],
              ),
              Text(middle, style: code),
            ],
          );
        }
        return Row(
          children: [
            end(slice.departAt, slice.from),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  children: [
                    Text(middle, textAlign: TextAlign.center, style: code),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(child: Divider(color: muted, height: 1)),
                        for (var i = 0; i < slice.stops; i++) ...[
                          Icon(Icons.circle, size: 6, color: muted),
                          Expanded(child: Divider(color: muted, height: 1)),
                        ],
                        Icon(Icons.flight, size: 14, color: muted),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            end(slice.arriveAt, slice.to, arrive: true),
          ],
        );
      },
    );
  }
}

// ---- review and book ------------------------------------------------------------------------

const _titles = ['mr', 'ms', 'mrs', 'miss', 'dr'];

class _PassengerForm {
  _PassengerForm(this.id, this.type);
  final String id;
  final String type;
  String? title;
  final given = TextEditingController();
  final family = TextEditingController();
  DateTime? bornOn;
  String? gender;

  void dispose() {
    given.dispose();
    family.dispose();
  }
}

class FlightCheckoutScreen extends StatefulWidget {
  const FlightCheckoutScreen({
    super.key,
    required this.offer,
    required this.search,
  });
  final FlightOffer offer;
  final FlightSearch search;

  @override
  State<FlightCheckoutScreen> createState() => _FlightCheckoutScreenState();
}

class _FlightCheckoutScreenState extends State<FlightCheckoutScreen> {
  final _scroll = ScrollController();
  late FlightOffer _offer = widget.offer;
  bool _checking = true;
  DateTime? _checkedAt;
  Money? _changedFrom;
  FlightTrouble? _trouble;
  late final List<_PassengerForm> _people = [
    for (final p in widget.offer.passengers) _PassengerForm(p.id, p.type),
  ];
  final _email = TextEditingController();
  final _phone = TextEditingController();
  bool _accepted = false;
  bool _booking = false;
  String? _formError;

  @override
  void initState() {
    super.initState();
    unawaited(_check());
  }

  @override
  void dispose() {
    for (final p in _people) {
      p.dispose();
    }
    _email.dispose();
    _phone.dispose();
    _scroll.dispose();
    super.dispose();
  }

  /// The fare again from the airline: the price on screen is the price now.
  Future<void> _check() async {
    final supply = flightSupply;
    setState(() {
      _checking = true;
      _trouble = null;
    });
    if (supply == null) {
      setState(() {
        _checking = false;
        _trouble = FlightTrouble.off;
      });
      return;
    }
    try {
      final fresh = await supply.offer(widget.offer.id);
      if (!mounted) return;
      setState(() {
        if (fresh.total != _offer.total) _changedFrom = _offer.total;
        _offer = fresh;
        _checking = false;
        _checkedAt = DateTime.now();
      });
    } on FlightRefused catch (e) {
      if (!mounted) return;
      setState(() {
        _checking = false;
        _trouble = e.trouble;
      });
    }
  }

  void _top() {
    if (_scroll.hasClients) {
      unawaited(
        _scroll.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        ),
      );
    }
  }

  List<FlightPassenger>? _collect(AppLocalizations l) {
    final email = _email.text.trim();
    final phone = _phone.text.replaceAll(RegExp(r'[\s()-]'), '');
    for (final p in _people) {
      if (p.title == null ||
          p.given.text.trim().isEmpty ||
          p.family.text.trim().isEmpty ||
          p.bornOn == null ||
          p.gender == null) {
        _formError = l.flightsMissing;
        return null;
      }
    }
    if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$').hasMatch(email)) {
      _formError = l.flightsBadEmail;
      return null;
    }
    if (!RegExp(r'^\+[1-9]\d{6,14}$').hasMatch(phone)) {
      _formError = l.flightsBadPhone;
      return null;
    }
    if (!_accepted) {
      _formError = l.flightsAcceptFirst;
      return null;
    }
    _formError = null;
    return [
      for (final p in _people)
        FlightPassenger(
          id: p.id,
          title: p.title!,
          givenName: p.given.text.trim(),
          familyName: p.family.text.trim(),
          bornOn: p.bornOn!,
          gender: p.gender!,
          email: email,
          phone: phone,
        ),
    ];
  }

  Future<void> _book() async {
    final l = AppLocalizations.of(context);
    final supply = flightSupply;
    if (supply == null || _booking) return;
    final people = _collect(l);
    setState(() {});
    if (people == null) {
      _top();
      return;
    }
    setState(() {
      _booking = true;
      _trouble = null;
    });
    final actions = ActionScope.of(context);
    final wallet = WalletScope.maybeOf(context);
    final navigator = Navigator.of(context);
    final tag = _tag(context);
    try {
      final done = await supply.book(_offer, people);
      // The booking is real once the airline gave its reference: kept in
      // the Wallet before anything else can go wrong.
      final first = done.offer.slices.first;
      final last = done.offer.slices.last;
      final names = [for (final p in people) '${p.givenName} ${p.familyName}']
          .join(', ');
      try {
        final saved = await actions.perform('wallet.save', {
          'kind': 'booking',
          'title': l.flightsWalletTitle(
            _placeName(first.from),
            _placeName(first.to),
          ),
          'holder': names,
          'validFrom': FlightSearch.day(first.departAt.date),
          'validUntil': FlightSearch.day(last.arriveAt.date),
          'notes': [
            '${l.flightsReference}: ${done.reference}',
            done.offer.airline,
            for (final s in done.offer.slices)
              for (final g in s.segments)
                '${g.flight} ${g.from.code} ${FlightSearch.day(g.departAt.date)} '
                    '${g.departAt.hhmm} → ${g.to.code} ${g.arriveAt.hhmm}',
            formatMoney(done.total, tag),
            if (done.test) l.flightsTestBooking,
          ].join('\n'),
        });
        // The order and its cancel token stay with the item, so this phone
        // can cancel it later on the airline's terms (AGT-05).
        final id = saved.facts['id'];
        final item = id is String ? wallet?.item(id) : null;
        if (item != null &&
            done.orderId.isNotEmpty &&
            done.cancelToken.isNotEmpty) {
          await wallet!.save(
            item.withBooking(
              order: BookingOrder(
                orderId: done.orderId,
                token: done.cancelToken,
                test: done.test,
              ),
            ),
          );
        }
      } on Object {
        // The booking stands; the screen still shows its reference.
      }
      if (!mounted) return;
      unawaited(
        navigator.pushReplacement(
          MaterialPageRoute<void>(
            builder: (_) => FlightBookedScreen(booking: done),
          ),
        ),
      );
    } on FlightRefused catch (e) {
      if (!mounted) return;
      setState(() {
        _booking = false;
        _trouble = e.trouble;
      });
      if (e.trouble == FlightTrouble.priceChanged) unawaited(_check());
      _top();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final tag = _tag(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final o = _offer;
    final open = flightSupply?.bookingOpen ?? false;
    final trouble = _trouble;
    final canBook =
        !_checking &&
        trouble != FlightTrouble.offerGone &&
        trouble != FlightTrouble.off &&
        trouble != FlightTrouble.unconfirmed;

    Widget field(
      TextEditingController c,
      String label,
      String keyName, {
      TextInputType? type,
      String? hint,
      bool caps = true,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        key: Key(keyName),
        controller: c,
        keyboardType: type,
        autocorrect: false,
        textCapitalization: caps
            ? TextCapitalization.words
            : TextCapitalization.none,
        decoration: InputDecoration(labelText: label, hintText: hint),
      ),
    );

    final children = <Widget>[
      if (trouble != null) ...[
        TbNotice(
          message: trouble == FlightTrouble.priceChanged && _changedFrom == null
              ? l.flightsOfferGone
              : troubleText(trouble, l),
          messageKey: const Key('flights-checkout-trouble'),
          tone: trouble == FlightTrouble.unconfirmed
              ? TbNoticeTone.caution
              : TbNoticeTone.error,
          actionLabel: trouble == FlightTrouble.offerGone
              ? l.flightsSearchAgain
              : trouble == FlightTrouble.offline
              ? l.flightsRetry
              : null,
          actionIcon: Icons.refresh,
          actionKey: const Key('flights-checkout-action'),
          onAction: trouble == FlightTrouble.offerGone
              ? () => Navigator.of(context).pop()
              : _check,
        ),
        const SizedBox(height: TbSpace.gap),
      ],
      if (_changedFrom case final was?) ...[
        TbNotice(
          message: l.flightsPriceChanged(
            formatMoney(was, tag),
            formatMoney(o.total, tag),
          ),
          messageKey: const Key('flights-price-changed'),
          icon: Icons.price_change_outlined,
          tone: TbNoticeTone.caution,
        ),
        const SizedBox(height: TbSpace.gap),
      ],
      if (_formError case final e?) ...[
        TbNotice(
          message: e,
          messageKey: const Key('flights-form-error'),
          tone: TbNoticeTone.error,
        ),
        const SizedBox(height: TbSpace.gap),
      ],
      // The price first, with when it was checked.
      Material(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(TbSpace.card),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.flightsTotalToPay, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 4),
              Text(
                formatMoney(o.total, tag),
                key: const Key('flights-checkout-total'),
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontVariations: const [FontVariation('wght', 700)],
                ),
              ),
              if (o.tax case final t?)
                Text(
                  l.flightsTaxIncluded(formatMoney(t, tag)),
                  style: theme.textTheme.bodySmall?.copyWith(color: muted),
                ),
              const SizedBox(height: 8),
              if (_checking)
                Row(
                  key: const Key('flights-checking'),
                  children: [
                    const SizedBox.square(
                      dimension: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l.flightsCheckingPrice,
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                )
              else if (_checkedAt case final at?)
                Text(
                  l.flightsPriceChecked(DateFormat.Hm().format(at)),
                  key: const Key('flights-checked'),
                  style: theme.textTheme.bodySmall?.copyWith(color: muted),
                ),
            ],
          ),
        ),
      ),
      // Booking not open yet: said before the details, not after them.
      if (!open) ...[
        const SizedBox(height: TbSpace.gap),
        TbNotice(
          message: l.flightsBookingOff,
          messageKey: const Key('flights-booking-off'),
          icon: Icons.info_outline,
          tone: TbNoticeTone.info,
        ),
      ],
      for (var i = 0; i < o.slices.length; i++) ...[
        const SizedBox(height: TbSpace.section),
        TbSectionLabel(
          '${i == 0 ? l.flightsOutbound : l.flightsReturn}$kDotSeparator'
          '${_day(o.slices[i].departAt.date, tag)}',
        ),
        _SliceDetail(slice: o.slices[i]),
      ],
      const SizedBox(height: TbSpace.section),
      TbSectionLabel(l.flightsRules),
      TbRowGroup(
        children: [
          TbRow(
            icon: Icons.luggage_outlined,
            title: l.flightsCheckedBags(o.checkedBags),
            subtitle: l.flightsCarryOn(o.carryOnBags),
          ),
          TbRow(
            icon: Icons.edit_calendar_outlined,
            title: l.flightsChanges,
            subtitle: _rule(o.changeable, o.changePenalty, l, tag),
          ),
          TbRow(
            icon: Icons.currency_exchange,
            title: l.flightsRefunds,
            subtitle: _rule(o.refundable, o.refundPenalty, l, tag),
          ),
        ],
      ),
    ];

    if (open) {
      for (var i = 0; i < _people.length; i++) {
        final p = _people[i];
        children.addAll([
          const SizedBox(height: TbSpace.section),
          TbSectionLabel(
            '${l.flightsTraveler(i + 1)}$kDotSeparator'
            '${p.type == 'adult' ? l.flightsAdult : l.flightsChild}',
          ),
          _Card(
            children: [
              Text(
                l.flightsNamesAsPassport,
                style: theme.textTheme.bodySmall?.copyWith(color: muted),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                key: Key('flights-p$i-title'),
                initialValue: p.title,
                decoration: InputDecoration(labelText: l.flightsTitleField),
                items: [
                  for (final t in _titles)
                    DropdownMenuItem(value: t, child: Text(_titleText(t, l))),
                ],
                onChanged: (v) => setState(() => p.title = v),
              ),
              const SizedBox(height: 12),
              field(p.given, l.flightsGivenNames, 'flights-p$i-given'),
              field(p.family, l.flightsFamilyName, 'flights-p$i-family'),
              InkWell(
                key: Key('flights-p$i-born'),
                borderRadius: BorderRadius.circular(12),
                onTap: () async {
                  final now = DateTime.now();
                  doneTyping();

                  final got = await showDatePicker(
                    context: context,
                    initialDatePickerMode: DatePickerMode.year,
                    firstDate: DateTime(now.year - 110),
                    lastDate: DateTime(now.year, now.month, now.day - 1),
                    initialDate:
                        p.bornOn ??
                        DateTime(now.year - (p.type == 'adult' ? 30 : 8)),
                  );
                  if (got != null) setState(() => p.bornOn = got);
                },
                child: InputDecorator(
                  isEmpty: p.bornOn == null,
                  decoration: InputDecoration(
                    labelText: l.flightsBornOn,
                    suffixIcon: const Icon(Icons.event_outlined),
                  ),
                  child: Text(
                    p.bornOn == null ? '' : _dateLong(p.bornOn!, tag),
                    key: Key('flights-p$i-born-text'),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(l.flightsSex, style: theme.textTheme.bodySmall),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                children: [
                  for (final g in ['f', 'm'])
                    ChoiceChip(
                      key: Key('flights-p$i-sex-$g'),
                      label: TbChipLabel(
                        g == 'f' ? l.flightsFemale : l.flightsMale,
                        maxWidth: tbChipRowWidth(context),
                      ),
                      selected: p.gender == g,
                      onSelected: (_) => setState(() => p.gender = g),
                    ),
                ],
              ),
            ],
          ),
        ]);
      }
      children.addAll([
        const SizedBox(height: TbSpace.section),
        TbSectionLabel(l.flightsContact),
        _Card(
          children: [
            Text(
              l.flightsContactHint,
              style: theme.textTheme.bodySmall?.copyWith(color: muted),
            ),
            const SizedBox(height: 12),
            field(
              _email,
              l.flightsEmail,
              'flights-email',
              type: TextInputType.emailAddress,
              caps: false,
            ),
            field(
              _phone,
              l.flightsPhone,
              'flights-phone',
              type: TextInputType.phone,
              hint: '+',
              caps: false,
            ),
          ],
        ),
        const SizedBox(height: TbSpace.section),
        TbRowGroup(
          children: [
            MergeSemantics(
              child: InkWell(
                key: const Key('flights-accept'),
                onTap: () => setState(() => _accepted = !_accepted),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      Checkbox(
                        value: _accepted,
                        onChanged: (v) => setState(() => _accepted = v!),
                      ),
                      Expanded(
                        child: Text(
                          l.flightsAccept,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (o.conditionsUrl case final u?)
              TbRow(
                key: const Key('flights-conditions'),
                icon: Icons.description_outlined,
                title: l.flightsConditions,
                onTap: () => openBookingLink(u),
              ),
          ],
        ),
        const SizedBox(height: TbSpace.gap),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            l.flightsPaidToProvider,
            style: theme.textTheme.bodySmall?.copyWith(color: muted),
          ),
        ),
      ]);
    }

    return Scaffold(
      appBar: AppBar(title: PageTitle(l.flightsReview)),
      bottomNavigationBar: open
          ? TbBottomAction(
              buttonKey: const Key('flights-book'),
              icon: _booking ? Icons.hourglass_top : Icons.lock_outline,
              label: _booking
                  ? l.flightsBooking
                  : l.flightsBook(formatMoney(o.total, tag)),
              onPressed: canBook && !_booking ? _book : null,
            )
          : TbBottomAction(
              buttonKey: const Key('flights-open-google'),
              icon: Icons.open_in_new,
              label: l.flightsOpenGoogle,
              onPressed: () =>
                  openBookingLink(googleFlightsFor(widget.search, tag)),
            ),
      body: PageColumn(
        child: ListView(
          controller: _scroll,
          padding: kPagePadding,
          children: children,
        ),
      ),
    );
  }
}

String _dateLong(DateTime d, String tag) {
  for (final locale in [tag.replaceAll('-', '_'), 'en']) {
    try {
      return DateFormat.yMMMd(locale).format(d);
    } on Object {
      // fall through
    }
  }
  return FlightSearch.day(d);
}

String _titleText(String t, AppLocalizations l) => switch (t) {
  'mr' => l.flightsTitleMr,
  'ms' => l.flightsTitleMs,
  'mrs' => l.flightsTitleMrs,
  'miss' => l.flightsTitleMiss,
  _ => l.flightsTitleDr,
};

String _rule(bool? allowed, Money? fee, AppLocalizations l, String tag) =>
    switch (allowed) {
      null => l.flightsRuleAsk,
      false => l.flightsRuleNo,
      true when fee != null && fee.value > 0 => l.flightsRuleFee(
        formatMoney(fee, tag),
      ),
      true => l.flightsRuleYes,
    };

class _Card extends StatelessWidget {
  const _Card({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Material(
    color: Theme.of(context).colorScheme.surfaceContainer,
    borderRadius: BorderRadius.circular(22),
    child: Padding(
      padding: const EdgeInsets.all(TbSpace.card),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    ),
  );
}

/// Each flight of one way, with the connection time between them.
class _SliceDetail extends StatelessWidget {
  const _SliceDetail({required this.slice});
  final FlightSlice slice;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final scaler = MediaQuery.textScalerOf(context);
    final timeStyle = theme.textTheme.titleMedium?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    // The time column is as wide as "00:00" at this text size; at large
    // text the time goes above the airport instead.
    final measure = TextPainter(
      text: TextSpan(text: '00:00', style: timeStyle),
      textScaler: scaler,
      textDirection: TextDirection.ltr,
    )..layout();
    final column = measure.width + 12;
    measure.dispose();
    final stacked = scaler.scale(16) > 24;
    final rows = <Widget>[];
    for (var i = 0; i < slice.segments.length; i++) {
      final g = slice.segments[i];
      if (i > 0) {
        final prev = slice.segments[i - 1];
        final wait = g.departAt.minutes - prev.arriveAt.minutes;
        rows.add(
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                Icon(Icons.schedule, size: 16, color: muted),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    wait > 0
                        ? l.flightsLayover(
                            flightDuration(wait, l),
                            _placeName(g.from),
                          )
                        : _placeName(g.from),
                    style: theme.textTheme.bodySmall?.copyWith(color: muted),
                  ),
                ),
              ],
            ),
          ),
        );
      }
      Widget stop(FlightClock t, FlightPlace p) {
        final timeText = Text(t.hhmm, style: timeStyle, softWrap: false);
        final place = Text(
          '${p.name.isEmpty ? p.code : p.name} (${p.code})',
          style: theme.textTheme.bodyMedium,
        );
        if (stacked) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [timeText, place],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: column, child: timeText),
            Expanded(child: place),
          ],
        );
      }

      rows.addAll([
        stop(g.departAt, g.from),
        Padding(
          padding: EdgeInsetsDirectional.only(
            start: stacked ? 0 : column,
            top: 6,
            bottom: 6,
          ),
          child: Text(
            [
              '${g.carrier} ${g.flight}',
              if (g.minutes case final m?) flightDuration(m, l),
              if (g.operatedBy case final op? when op != g.carrier)
                l.flightsOperatedBy(op),
            ].join(kDotSeparator),
            style: theme.textTheme.bodySmall?.copyWith(color: muted),
          ),
        ),
        stop(g.arriveAt, g.to),
      ]);
    }
    return _Card(children: rows);
  }
}

// ---- booked ---------------------------------------------------------------------------------

class FlightBookedScreen extends StatelessWidget {
  const FlightBookedScreen({super.key, required this.booking});
  final FlightBooking booking;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final tag = _tag(context);
    final scheme = theme.colorScheme;
    final o = booking.offer;
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false),
      bottomNavigationBar: TbBottomAction(
        buttonKey: const Key('flights-done'),
        icon: Icons.check,
        label: l.flightsDone,
        onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
      ),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            Center(
              child: Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_rounded,
                  size: 48,
                  color: scheme.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(height: TbSpace.card),
            BalancedText(
              l.flightsBooked,
              key: const Key('flights-booked'),
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                fontVariations: const [FontVariation('wght', 700)],
              ),
            ),
            const SizedBox(height: TbSpace.section),
            if (booking.test) ...[
              TbNotice(
                message: l.flightsTestBooking,
                icon: Icons.science_outlined,
                tone: TbNoticeTone.caution,
              ),
              const SizedBox(height: TbSpace.gap),
            ],
            _Card(
              children: [
                Text(l.flightsReference, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 4),
                Row(
                  children: [
                    // One line always: a reference read out at a desk must
                    // never break.
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: SelectableText(
                          booking.reference,
                          key: const Key('flights-reference'),
                          maxLines: 1,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontVariations: const [FontVariation('wght', 700)],
                            letterSpacing: 4,
                          ),
                        ),
                      ),
                    ),
                    IconButton.filledTonal(
                      key: const Key('flights-copy'),
                      tooltip: l.flightsCopy,
                      icon: const Icon(Icons.copy_rounded),
                      onPressed: () async {
                        final messenger = ScaffoldMessenger.of(context);
                        await Clipboard.setData(
                          ClipboardData(text: booking.reference),
                        );
                        messenger.showSnackBar(
                          SnackBar(content: Text(l.flightsCopied)),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  l.flightsReferenceHint(o.airline),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: TbSpace.gap),
            Material(
              color: scheme.surfaceContainer,
              borderRadius: BorderRadius.circular(22),
              child: Padding(
                padding: const EdgeInsets.all(TbSpace.card),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final s in o.slices) ...[
                      Text(
                        _day(s.departAt.date, tag),
                        style: theme.textTheme.labelLarge,
                      ),
                      const SizedBox(height: 6),
                      SliceLine(slice: s),
                      const SizedBox(height: 12),
                    ],
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            l.flightsTotalPaid,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                        Text(
                          formatMoney(booking.total, tag),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontVariations: const [FontVariation('wght', 700)],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: TbSpace.gap),
            TbNotice(
              message: l.flightsSavedWallet,
              messageKey: const Key('flights-saved-wallet'),
              icon: Icons.wallet_outlined,
              tone: TbNoticeTone.info,
            ),
          ],
        ),
      ),
    );
  }
}
