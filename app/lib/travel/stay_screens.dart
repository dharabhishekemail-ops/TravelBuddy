part of 'flight_screens.dart';

// Lina books hotels (WP-39): search, hotels, rooms and rates, review and
// book, booked.  The same pages whether the traveler taps or Lina asks
// (HUM-03).  The price is checked again before the review and booked only at
// the price on screen, only on the traveler's tap; a rate paid at the hotel
// is shown but booked with the hotel.

/// Booking.com with the stay filled in, for when booking in the app is not
/// open (the same public link as the trip's hand-off).  With [hotel], the
/// one the traveler chose is searched for by name, so it is not looked for
/// again.
Uri bookingComFor(StaySearch s, String tag, {String? hotel}) =>
    Uri.https('www.booking.com', '/searchresults.html', {
      'ss': hotel == null || hotel.trim().isEmpty
          ? _placeName(s.place)
          : '${hotel.trim()}, ${_placeName(s.place)}',
      'checkin': FlightSearch.day(s.checkIn),
      'checkout': FlightSearch.day(s.checkOut),
      'group_adults': '${s.adults}',
      'no_rooms': '${s.rooms}',
      if (s.childAges.isNotEmpty) ...{
        'group_children': '${s.childAges.length}',
        'age': [for (final a in s.childAges) '$a'],
      },
      'lang': tag.split(RegExp('[-_]')).first,
    });

/// A moment (UTC from the provider) in the phone's own time: "Jan 8, 23:59".
/// A moment in the traveler's own time zone: the date in their language and
/// the time the way their phone shows the clock (12- or 24-hour), the same
/// as every other time on these pages.
String _moment(DateTime utc, BuildContext context, String tag) {
  final t = utc.toLocal();
  final clock = TimeOfDay.fromDateTime(t).format(context);
  for (final locale in [tag.replaceAll('-', '_'), 'en']) {
    try {
      return '${DateFormat.MMMd(locale).format(t)}, $clock';
    } on Object {
      // fall through
    }
  }
  return t.toIso8601String();
}

String boardText(StayBoard b, AppLocalizations l) => switch (b) {
  StayBoard.roomOnly => l.staysRoomOnly,
  StayBoard.breakfast => l.staysBreakfast,
  StayBoard.halfBoard => l.staysHalfBoard,
  StayBoard.fullBoard => l.staysFullBoard,
  StayBoard.allInclusive => l.staysAllInclusive,
};

/// "Free cancellation until Jan 8, 23:59", "Partly refundable" or
/// "Non-refundable".
String refundText(StayRate r, BuildContext context, String tag) {
  final l = AppLocalizations.of(context);
  return switch (r.freeCancellationUntil) {
    final DateTime until => l.staysFreeCancelUntil(
      _moment(until, context, tag),
    ),
    null when r.partlyRefundable => l.staysPartRefund,
    null => l.staysNoRefund,
  };
}

String _guestsText(StaySearch s, AppLocalizations l) => [
  l.flightsTravelers(s.guests),
  if (s.rooms > 1) l.staysRooms(s.rooms),
].join(kDotSeparator);

/// Stars as a row of small icons, read out as "4-star hotel".
class _Stars extends StatelessWidget {
  const _Stars(this.count);
  final int count;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final size = MediaQuery.textScalerOf(context).scale(14);
    return Semantics(
      label: l.staysStars(count),
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < count; i++)
            Icon(
              Icons.star_rounded,
              size: size,
              color: Theme.of(context).colorScheme.primary,
            ),
        ],
      ),
    );
  }
}

/// The review score in a pill, with how many reviews.
class _Score extends StatelessWidget {
  const _Score(this.hotel);
  final StayHotel hotel;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final score = hotel.reviewScore!;
    return Wrap(
      spacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: theme.colorScheme.secondaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            child: Text(
              NumberFormat(
                '0.0',
                _tag(context).replaceAll('-', '_'),
              ).format(score),
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.onSecondaryContainer,
                fontWeight: FontWeight.w700,
                fontVariations: const [FontVariation('wght', 700)],
              ),
            ),
          ),
        ),
        if (hotel.reviewCount case final n? when n > 0)
          Text(
            l.staysReviews(n),
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}

// ---- search --------------------------------------------------------------------------------

class StaySearchScreen extends StatefulWidget {
  const StaySearchScreen({
    super.key,
    this.place,
    this.placeQuery,
    this.checkIn,
    this.checkOut,
    this.adults = 1,
    this.childAges = const [],
  });

  /// Filled in from a trip where known.
  final FlightPlace? place;

  /// The trip's place by name: looked up on open, the first match with a
  /// point filled in (the traveler can still change it).
  final String? placeQuery;
  final DateTime? checkIn;
  final DateTime? checkOut;
  final int adults;
  final List<int> childAges;

  @override
  State<StaySearchScreen> createState() => _StaySearchScreenState();
}

class _StaySearchScreenState extends State<StaySearchScreen> {
  FlightPlace? _place;
  late DateTime _in;
  late DateTime _out;
  int _adults = 1;
  int _rooms = 1;
  final List<int> _children = [];
  String? _error;

  static DateTime _today() {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day);
  }

  @override
  void initState() {
    super.initState();
    final today = _today();
    _place = widget.place;
    final i = widget.checkIn;
    _in = i != null && !i.isBefore(today)
        ? i
        : today.add(const Duration(days: 14));
    final o = widget.checkOut;
    _out = o != null && o.isAfter(_in) && o.difference(_in).inDays <= 30
        ? o
        : _in.add(const Duration(days: 2));
    _adults = widget.adults.clamp(1, 8);
    _children.addAll(widget.childAges.take(6));
    final q = widget.placeQuery?.trim() ?? '';
    if (_place == null && q.length >= 2) unawaited(_lookUp(q));
  }

  Future<void> _lookUp(String q) async {
    try {
      final found = await staySupply?.places(q) ?? const <FlightPlace>[];
      if (!mounted || _place != null || found.isEmpty) return;
      setState(() => _place = found.first);
    } on FlightRefused {
      // Left empty: the traveler chooses.
    }
  }

  Future<void> _pickPlace() async {
    final got = await Navigator.of(context).push<FlightPlace>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => const FlightPlacePicker(from: false, stays: true),
      ),
    );
    if (got == null || !mounted) return;
    setState(() {
      _place = got;
      _error = null;
    });
  }

  Future<void> _pickDates() async {
    doneTyping();
    final got = await showDateRangePicker(
      context: context,
      firstDate: _today(),
      lastDate: _today().add(const Duration(days: 330)),
      initialDateRange: DateTimeRange(start: _in, end: _out),
    );
    if (got == null || !mounted) return;
    setState(() {
      _in = got.start;
      // A stay is at least one night.
      _out = got.end.isAfter(got.start)
          ? got.end
          : got.start.add(const Duration(days: 1));
      _error = null;
    });
  }

  void _search() {
    final l = AppLocalizations.of(context);
    final place = _place;
    if (place == null || place.lat == null) {
      setState(() => _error = l.staysNeedPlace);
      return;
    }
    if (_out.difference(_in).inDays > 30) {
      setState(() => _error = l.staysTooLong);
      return;
    }
    final s = StaySearch(
      place: place,
      checkIn: _in,
      checkOut: _out,
      rooms: _rooms,
      adults: _adults,
      childAges: List.of(_children),
    );
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => StayResultsScreen(search: s)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final tag = _tag(context);
    final nights = DateTime.utc(
      _out.year,
      _out.month,
      _out.day,
    ).difference(DateTime.utc(_in.year, _in.month, _in.day)).inDays;
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.staysTitle)),
      bottomNavigationBar: TbBottomAction(
        buttonKey: const Key('stays-search'),
        icon: Icons.search,
        label: l.staysSearch,
        onPressed: _search,
      ),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            if (_error case final e?) ...[
              TbNotice(
                message: e,
                messageKey: const Key('stays-error'),
                tone: TbNoticeTone.error,
              ),
              const SizedBox(height: TbSpace.gap),
            ],
            TbRowGroup(
              children: [
                TbRow(
                  key: const Key('stays-place'),
                  icon: Icons.place_outlined,
                  title: _place == null
                      ? l.staysChoosePlace
                      : _placeName(_place!),
                  subtitle: l.staysWhere,
                  onTap: _pickPlace,
                ),
                TbRow(
                  key: const Key('stays-dates'),
                  icon: Icons.date_range_outlined,
                  title: '${_day(_in, tag)} – ${_day(_out, tag)}',
                  subtitle: l.staysNights(nights),
                  onTap: _pickDates,
                ),
              ],
            ),
            const SizedBox(height: TbSpace.section),
            TbSectionLabel(l.flightsWho),
            TbRowGroup(
              children: [
                _Stepper(
                  keyName: 'stays-adults',
                  label: l.flightsAdults,
                  value: _adults,
                  min: _rooms,
                  max: 8,
                  onChanged: (v) => setState(() => _adults = v),
                ),
                for (var i = 0; i < _children.length; i++)
                  _ChildAge(
                    key: Key('stays-child-$i'),
                    label: l.flightsChildAge(i + 1),
                    age: _children[i],
                    onChanged: (v) => setState(() => _children[i] = v),
                    onRemove: () => setState(() => _children.removeAt(i)),
                  ),
                if (_children.length < 6)
                  TbRow(
                    key: const Key('stays-add-child'),
                    icon: Icons.child_care_outlined,
                    title: l.flightsAddChild,
                    onTap: () => setState(() => _children.add(8)),
                  ),
                _Stepper(
                  keyName: 'stays-rooms',
                  label: l.staysRoomsLabel,
                  value: _rooms,
                  min: 1,
                  max: _adults < 4 ? _adults : 4,
                  onChanged: (v) => setState(() => _rooms = v),
                ),
              ],
            ),
            const SizedBox(height: TbSpace.gap),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                l.staysPaidToProvider,
                style: theme.textTheme.bodySmall?.copyWith(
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

// ---- results -------------------------------------------------------------------------------

enum StaySort { cheapest, rating }

/// What was last found, so Lina's "show the second hotel" opens it.
class StayState extends ChangeNotifier {
  StaySearch? search;
  List<StayOption> found = const [];
  bool test = false;

  StayOption? option(String id) {
    for (final o in found) {
      if (o.id == id) return o;
    }
    return null;
  }

  void set(StaySearch s, List<StayOption> stays, bool isTest) {
    search = s;
    found = stays;
    test = isTest;
    notifyListeners();
  }
}

final stayState = StayState();

class StayResultsScreen extends StatefulWidget {
  const StayResultsScreen({super.key, required this.search, this.found});
  final StaySearch search;

  /// Already found (Lina's search); otherwise searched on open.
  final List<StayOption>? found;

  @override
  State<StayResultsScreen> createState() => _StayResultsScreenState();
}

class _StayResultsScreenState extends State<StayResultsScreen> {
  List<StayOption>? _found;
  bool _test = false;
  FlightTrouble? _trouble;
  StaySort _sort = StaySort.cheapest;

  @override
  void initState() {
    super.initState();
    if (widget.found case final f?) {
      _found = f;
      _test = stayState.test;
    } else {
      unawaited(_load());
    }
  }

  Future<void> _load() async {
    final supply = staySupply;
    setState(() {
      _found = null;
      _trouble = null;
    });
    if (supply == null) {
      setState(() => _trouble = FlightTrouble.off);
      return;
    }
    try {
      final got = await supply.search(widget.search);
      stayState.set(widget.search, got.stays, got.test);
      if (!mounted) return;
      setState(() {
        _found = got.stays;
        _test = got.test;
      });
    } on FlightRefused catch (e) {
      if (!mounted) return;
      setState(() => _trouble = e.trouble);
    }
  }

  List<StayOption> _sorted() {
    final list = List.of(_found ?? const <StayOption>[]);
    switch (_sort) {
      case StaySort.cheapest:
        list.sort((a, b) => a.cheapest.value.compareTo(b.cheapest.value));
      case StaySort.rating:
        list.sort(
          (a, b) =>
              (b.hotel.reviewScore ?? -1).compareTo(a.hotel.reviewScore ?? -1),
        );
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final tag = _tag(context);
    final s = widget.search;
    String whole(String t) => t.replaceAll(' ', '\u00A0');
    final head = [
      // Each date kept whole; the range may break after the dash.
      '${whole(_day(s.checkIn, tag))} – ${whole(_day(s.checkOut, tag))}',
      whole(l.staysNights(s.nights)),
      whole(_guestsText(s, l)),
    ].join(kDotSeparator);
    final trouble = _trouble;
    final found = _found;
    return Scaffold(
      appBar: AppBar(title: PageTitle(_placeName(s.place))),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            Text(
              head,
              key: const Key('stays-summary'),
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: TbSpace.gap),
            if (trouble != null)
              TbNotice(
                message: troubleText(trouble, l),
                messageKey: const Key('stays-trouble'),
                tone: TbNoticeTone.error,
                actionLabel: switch (trouble) {
                  FlightTrouble.off => l.staysOpenBookingCom,
                  FlightTrouble.limit => null,
                  _ => l.flightsRetry,
                },
                actionIcon: trouble == FlightTrouble.off
                    ? Icons.open_in_new
                    : Icons.refresh,
                actionKey: const Key('stays-trouble-action'),
                onAction: trouble == FlightTrouble.off
                    ? () => openBookingLink(bookingComFor(s, tag))
                    : _load,
              )
            else if (found == null)
              Padding(
                key: const Key('stays-searching'),
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: TbSpace.gap),
                    Text(l.staysSearching, textAlign: TextAlign.center),
                  ],
                ),
              )
            else ...[
              if (_test) ...[
                TbNotice(
                  message: l.staysTestMode,
                  messageKey: const Key('stays-test-mode'),
                  icon: Icons.science_outlined,
                ),
                const SizedBox(height: TbSpace.gap),
              ],
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final o in StaySort.values)
                    ChoiceChip(
                      key: Key('stays-sort-${o.name}'),
                      label: TbChipLabel(switch (o) {
                        StaySort.cheapest => l.flightsSortCheapest,
                        StaySort.rating => l.staysSortRating,
                      }, maxWidth: tbChipRowWidth(context)),
                      selected: _sort == o,
                      onSelected: (_) => setState(() => _sort = o),
                    ),
                ],
              ),
              const SizedBox(height: TbSpace.gap),
              if (found.isEmpty)
                TbEmptyState(
                  key: const Key('stays-none'),
                  icon: Icons.hotel_outlined,
                  title: l.staysNone,
                )
              else
                for (final o in _sorted()) ...[
                  StayOptionCard(
                    option: o,
                    nights: s.nights,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => StayRoomsScreen(search: s, option: o),
                      ),
                    ),
                  ),
                  const SizedBox(height: TbSpace.gap),
                ],
            ],
          ],
        ),
      ),
    );
  }
}

class StayOptionCard extends StatelessWidget {
  const StayOptionCard({
    super.key,
    required this.option,
    required this.nights,
    required this.onTap,
  });
  final StayOption option;
  final int nights;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final tag = _tag(context);
    final h = option.hotel;
    final muted = theme.colorScheme.onSurfaceVariant;
    final price = Text(
      formatMoney(option.cheapest, tag),
      key: Key('stay-price-${option.id}'),
      style: theme.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        fontVariations: const [FontVariation('wght', 700)],
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
    return Material(
      key: Key('stay-${option.id}'),
      color: theme.colorScheme.surfaceContainer,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(TbSpace.card),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (h.stars case final n?) ...[
                _Stars(n),
                const SizedBox(height: 4),
              ],
              Text(
                h.name,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontVariations: const [FontVariation('wght', 600)],
                ),
              ),
              if (h.address.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  h.address,
                  style: theme.textTheme.bodySmall?.copyWith(color: muted),
                ),
              ],
              if (h.reviewScore != null) ...[
                const SizedBox(height: 8),
                _Score(h),
              ],
              const SizedBox(height: 12),
              Align(alignment: AlignmentDirectional.centerEnd, child: price),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Text(
                  [
                    l.staysTotalFor(nights),
                    // Its own line: a second fact, not a continuation.
                    if (option.dueAtProperty case final d?)
                      l.staysPlusAtHotel(formatMoney(d, tag)),
                  ].join('\n'),
                  textAlign: TextAlign.end,
                  style: theme.textTheme.bodySmall?.copyWith(color: muted),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---- rooms and rates -----------------------------------------------------------------------

class StayRoomsScreen extends StatefulWidget {
  const StayRoomsScreen({
    super.key,
    required this.search,
    required this.option,
  });
  final StaySearch search;
  final StayOption option;

  @override
  State<StayRoomsScreen> createState() => _StayRoomsScreenState();
}

class _StayRoomsScreenState extends State<StayRoomsScreen> {
  StayRooms? _rooms;
  FlightTrouble? _trouble;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final supply = staySupply;
    setState(() {
      _rooms = null;
      _trouble = null;
    });
    if (supply == null) {
      setState(() => _trouble = FlightTrouble.off);
      return;
    }
    try {
      final got = await supply.rooms(widget.option.id);
      if (!mounted) return;
      setState(() => _rooms = got);
    } on FlightRefused catch (e) {
      if (!mounted) return;
      setState(() => _trouble = e.trouble);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final h = _rooms?.stay.hotel ?? widget.option.hotel;
    final trouble = _trouble;
    final rooms = _rooms;
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.staysChooseRoom)),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            _Card(
              children: [
                if (h.stars case final n?) ...[
                  _Stars(n),
                  const SizedBox(height: 4),
                ],
                Text(
                  h.name,
                  key: const Key('stays-hotel-name'),
                  style: theme.textTheme.titleLarge,
                ),
                if (h.address.isNotEmpty)
                  Text(
                    h.address,
                    style: theme.textTheme.bodyMedium?.copyWith(color: muted),
                  ),
                if (h.reviewScore != null) ...[
                  const SizedBox(height: 8),
                  _Score(h),
                ],
                if (h.checkInAfter != null || h.checkOutBefore != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    [
                      if (h.checkInAfter case final t?) l.staysCheckInAfter(t),
                      if (h.checkOutBefore case final t?)
                        l.staysCheckOutBefore(t),
                    ].join(kDotSeparator),
                    style: theme.textTheme.bodySmall?.copyWith(color: muted),
                  ),
                ],
              ],
            ),
            const SizedBox(height: TbSpace.section),
            if (trouble != null)
              TbNotice(
                message: troubleText(trouble, l),
                messageKey: const Key('stays-rooms-trouble'),
                tone: TbNoticeTone.error,
                actionLabel: trouble == FlightTrouble.limit
                    ? null
                    : l.flightsRetry,
                actionIcon: Icons.refresh,
                actionKey: const Key('stays-rooms-retry'),
                onAction: _load,
              )
            else if (rooms == null)
              const Padding(
                key: Key('stays-rooms-loading'),
                padding: EdgeInsets.all(32),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (rooms.rooms.isEmpty)
              TbEmptyState(
                key: const Key('stays-rooms-none'),
                icon: Icons.bed_outlined,
                title: l.staysNoRooms,
              )
            else
              for (final room in rooms.rooms) ...[
                TbSectionLabel(room.name.isEmpty ? l.staysRoom : room.name),
                for (final rate in room.rates) ...[
                  _RateCard(
                    rate: rate,
                    nights: widget.search.nights,
                    onChoose: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => StayCheckoutScreen(
                          search: widget.search,
                          option: rooms.stay,
                          room: room,
                          rate: rate,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: TbSpace.gap),
                ],
                const SizedBox(height: TbSpace.gap),
              ],
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                '${l.staysLocalTimes} ${l.staysPaidToProvider}',
                style: theme.textTheme.bodySmall?.copyWith(color: muted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RateCard extends StatelessWidget {
  const _RateCard({
    required this.rate,
    required this.nights,
    required this.onChoose,
  });
  final StayRate rate;
  final int nights;
  final VoidCallback onChoose;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final tag = _tag(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final free = rate.freeCancellationUntil != null;
    Widget fact(IconData icon, String text, {Color? color, Key? key}) =>
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Icon(
                  icon,
                  size: MediaQuery.textScalerOf(context).scale(16),
                  color: color ?? muted,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  text,
                  key: key,
                  style: theme.textTheme.bodyMedium?.copyWith(color: color),
                ),
              ),
            ],
          ),
        );
    return Material(
      key: Key('stay-rate-${rate.id}'),
      color: theme.colorScheme.surfaceContainer,
      borderRadius: BorderRadius.circular(22),
      child: Padding(
        padding: const EdgeInsets.all(TbSpace.card),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            fact(Icons.restaurant_outlined, boardText(rate.board, l)),
            fact(
              free ? Icons.event_available_outlined : Icons.event_busy_outlined,
              refundText(rate, context, tag),
              color: free ? theme.colorScheme.primary : null,
              key: Key('stay-refund-${rate.id}'),
            ),
            if (!rate.bookable)
              fact(Icons.storefront_outlined, l.staysPayAtHotel),
            const SizedBox(height: 8),
            Text(
              formatMoney(rate.total, tag),
              textAlign: TextAlign.end,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                fontVariations: const [FontVariation('wght', 700)],
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            Text(
              [
                l.staysTotalFor(nights),
                // Its own line, as on the results: a second fact.
                if (rate.dueAtProperty case final d?)
                  l.staysPlusAtHotel(formatMoney(d, tag)),
              ].join('\n'),
              textAlign: TextAlign.end,
              style: theme.textTheme.bodySmall?.copyWith(color: muted),
            ),
            const SizedBox(height: 12),
            FilledButton.tonal(
              key: Key('stay-choose-${rate.id}'),
              onPressed: onChoose,
              child: Text(l.staysChoose, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }
}

// ---- review and book -----------------------------------------------------------------------

class StayCheckoutScreen extends StatefulWidget {
  const StayCheckoutScreen({
    super.key,
    required this.search,
    required this.option,
    required this.room,
    required this.rate,
  });
  final StaySearch search;
  final StayOption option;
  final StayRoom room;
  final StayRate rate;

  @override
  State<StayCheckoutScreen> createState() => _StayCheckoutScreenState();
}

class _StayCheckoutScreenState extends State<StayCheckoutScreen> {
  final _scroll = ScrollController();
  StayQuote? _quote;
  bool _checking = true;
  DateTime? _checkedAt;
  FlightTrouble? _trouble;
  final _given = TextEditingController();
  final _family = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _requests = TextEditingController();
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
    _scroll.dispose();
    for (final c in [_given, _family, _email, _phone, _requests]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _check() async {
    final supply = staySupply;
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
      final q = await supply.quote(widget.rate.id);
      if (!mounted) return;
      setState(() {
        _quote = q;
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

  String? _problem(AppLocalizations l) {
    if (_given.text.trim().isEmpty || _family.text.trim().isEmpty) {
      return l.flightsMissing;
    }
    if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$')
        .hasMatch(_email.text.trim())) {
      return l.flightsBadEmail;
    }
    if (!RegExp(r'^\+[1-9]\d{6,14}$')
        .hasMatch(_phone.text.replaceAll(RegExp(r'[\s()-]'), ''))) {
      return l.flightsBadPhone;
    }
    if (!_accepted) return l.staysAcceptFirst;
    return null;
  }

  Future<void> _book() async {
    final l = AppLocalizations.of(context);
    final supply = staySupply;
    final quote = _quote;
    if (supply == null || quote == null || _booking) return;
    final problem = _problem(l);
    setState(() => _formError = problem);
    if (problem != null) {
      _top();
      return;
    }
    setState(() {
      _booking = true;
      _trouble = null;
    });
    final actions = ActionScope.of(context);
    final navigator = Navigator.of(context);
    final tag = _tag(context);
    final refund = refundText(widget.rate, context, tag);
    final guest = StayGuest(_given.text.trim(), _family.text.trim());
    try {
      final done = await supply.book(
        quote,
        [guest],
        email: _email.text.trim(),
        phone: _phone.text.replaceAll(RegExp(r'[\s()-]'), ''),
        requests: _requests.text.trim(),
      );
      // Real once the hotel gave its reference: kept in the Wallet first.
      final q = done.quote;
      try {
        await actions.perform('wallet.save', {
          'kind': 'booking',
          'title': q.hotel.name,
          'holder': '${guest.givenName} ${guest.familyName}',
          'validFrom': FlightSearch.day(q.checkIn),
          'validUntil': FlightSearch.day(q.checkOut),
          'notes': [
            '${l.flightsReference}: ${done.reference}',
            if (q.hotel.address.isNotEmpty) q.hotel.address,
            [
              if (widget.room.name.isNotEmpty) widget.room.name,
              boardText(widget.rate.board, l),
            ].join(' · '),
            refund,
            formatMoney(done.total, tag),
            if (q.dueAtProperty case final d?)
              l.staysPlusAtHotel(formatMoney(d, tag)),
            ?q.hotel.phone,
            if (done.test) l.staysTestBooking,
          ].join('\n'),
        });
      } on Object {
        // The booking stands; the screen still shows its reference.
      }
      if (!mounted) return;
      unawaited(
        navigator.pushReplacement(
          MaterialPageRoute<void>(
            builder: (_) => StayBookedScreen(booking: done),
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
    final s = widget.search;
    final rate = widget.rate;
    final q = _quote;
    final open = (staySupply?.bookingOpen ?? false) && rate.bookable;
    final trouble = _trouble;
    final total = q?.total ?? rate.total;
    final due = q?.dueAtProperty ?? rate.dueAtProperty;
    final canBook =
        !_checking &&
        q != null &&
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
      int lines = 1,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        key: Key(keyName),
        controller: c,
        keyboardType: type,
        minLines: 1,
        maxLines: lines,
        textCapitalization: caps
            ? TextCapitalization.words
            : TextCapitalization.none,
        decoration: InputDecoration(labelText: label, hintText: hint),
      ),
    );

    final children = <Widget>[
      if (trouble != null) ...[
        TbNotice(
          message: troubleText(trouble, l),
          messageKey: const Key('stays-checkout-trouble'),
          tone: trouble == FlightTrouble.unconfirmed
              ? TbNoticeTone.caution
              : TbNoticeTone.error,
          actionLabel: switch (trouble) {
            FlightTrouble.offerGone => l.staysOtherRooms,
            FlightTrouble.offline => l.flightsRetry,
            _ => null,
          },
          actionIcon: trouble == FlightTrouble.offerGone
              ? Icons.arrow_back
              : Icons.refresh,
          actionKey: const Key('stays-checkout-action'),
          onAction: trouble == FlightTrouble.offerGone
              ? () => Navigator.of(context).pop()
              : _check,
        ),
        const SizedBox(height: TbSpace.gap),
      ],
      if (_formError case final e?) ...[
        TbNotice(
          message: e,
          messageKey: const Key('stays-form-error'),
          tone: TbNoticeTone.error,
        ),
        const SizedBox(height: TbSpace.gap),
      ],
      _Card(
        children: [
          Text(l.flightsTotalToPay, style: theme.textTheme.titleSmall),
          const SizedBox(height: 4),
          Text(
            formatMoney(total, tag),
            key: const Key('stays-checkout-total'),
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              fontVariations: const [FontVariation('wght', 700)],
            ),
          ),
          Text(
            [
              l.staysTotalFor(s.nights),
              if (q?.tax ?? rate.tax case final t? when t.value > 0)
                l.flightsTaxIncluded(formatMoney(t, tag)),
            ].join(kDotSeparator),
            style: theme.textTheme.bodySmall?.copyWith(color: muted),
          ),
          if (due != null) ...[
            const SizedBox(height: 6),
            Text(
              l.staysDueAtHotel(formatMoney(due, tag)),
              key: const Key('stays-due-at-hotel'),
              style: theme.textTheme.bodyMedium,
            ),
          ],
          const SizedBox(height: 8),
          if (_checking)
            Row(
              key: const Key('stays-checking'),
              children: [
                SizedBox.square(
                  dimension: MediaQuery.textScalerOf(context).scale(14),
                  child: const CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l.staysChecking,
                    style: theme.textTheme.bodySmall?.copyWith(color: muted),
                  ),
                ),
              ],
            )
          else if (_checkedAt case final t?)
            Text(
              l.staysChecked(TimeOfDay.fromDateTime(t).format(context)),
              key: const Key('stays-checked'),
              style: theme.textTheme.bodySmall?.copyWith(color: muted),
            ),
        ],
      ),
      if (!open) ...[
        const SizedBox(height: TbSpace.gap),
        TbNotice(
          message: rate.bookable ? l.staysBookingSoon : l.staysPayAtHotelNote,
          messageKey: const Key('stays-booking-off'),
          tone: TbNoticeTone.info,
        ),
      ],
      const SizedBox(height: TbSpace.section),
      TbSectionLabel(l.staysYourStay),
      TbRowGroup(
        children: [
          TbRow(
            icon: Icons.hotel_outlined,
            title: (q?.hotel ?? widget.option.hotel).name,
            subtitle: (q?.hotel ?? widget.option.hotel).address,
          ),
          TbRow(
            icon: Icons.date_range_outlined,
            title:
                '${_dateLong(s.checkIn, tag)} – ${_dateLong(s.checkOut, tag)}',
            subtitle: [
              l.staysNights(s.nights),
              if (widget.option.hotel.checkInAfter case final t?)
                l.staysCheckInAfter(t),
              if (widget.option.hotel.checkOutBefore case final t?)
                l.staysCheckOutBefore(t),
            ].join(kDotSeparator),
          ),
          TbRow(
            icon: Icons.bed_outlined,
            title: widget.room.name.isEmpty ? l.staysRoom : widget.room.name,
            subtitle: [
              boardText(rate.board, l),
              _guestsText(s, l),
            ].join(kDotSeparator),
          ),
        ],
      ),
      const SizedBox(height: TbSpace.section),
      TbSectionLabel(l.staysCancellation),
      TbRowGroup(
        children: [
          TbRow(
            key: const Key('stays-refund'),
            icon: rate.freeCancellationUntil != null
                ? Icons.event_available_outlined
                : Icons.event_busy_outlined,
            title: refundText(rate, context, tag),
            subtitle: l.staysLocalTimes,
          ),
          for (final r in rate.refunds)
            if (r.amount.value < rate.total.value)
              TbRow(
                icon: Icons.payments_outlined,
                title: l.staysRefundBefore(
                  formatMoney(r.amount, tag),
                  _moment(r.before, context, tag),
                ),
              ),
          for (final (title, text) in rate.conditions)
            TbRow(
              icon: Icons.info_outline,
              title: title.isEmpty ? text : title,
              subtitle: title.isEmpty ? null : text,
            ),
        ],
      ),
      if (open) ...[
        const SizedBox(height: TbSpace.section),
        TbSectionLabel(l.staysLeadGuest),
        _Card(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                l.staysLeadGuestHint,
                style: theme.textTheme.bodySmall?.copyWith(color: muted),
              ),
            ),
            field(_given, l.flightsGivenNames, 'stays-given'),
            field(_family, l.flightsFamilyName, 'stays-family'),
            field(
              _email,
              l.flightsEmail,
              'stays-email',
              type: TextInputType.emailAddress,
              caps: false,
            ),
            field(
              _phone,
              l.flightsPhone,
              'stays-phone',
              type: TextInputType.phone,
              hint: '+',
              caps: false,
            ),
            field(
              _requests,
              l.staysRequests,
              'stays-requests',
              hint: l.staysRequestsHint,
              caps: false,
              lines: 3,
            ),
          ],
        ),
        const SizedBox(height: TbSpace.gap),
        TbRowGroup(
          children: [
            CheckboxListTile(
              key: const Key('stays-accept'),
              controlAffinity: ListTileControlAffinity.leading,
              value: _accepted,
              onChanged: (v) => setState(() => _accepted = v ?? false),
              title: Text(l.staysAccept),
            ),
          ],
        ),
      ],
      const SizedBox(height: TbSpace.gap),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Text(
          l.staysPaidToProvider,
          style: theme.textTheme.bodySmall?.copyWith(color: muted),
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: PageTitle(l.flightsReview)),
      bottomNavigationBar: open
          ? TbBottomAction(
              buttonKey: const Key('stays-book'),
              icon: Icons.lock_outline,
              label: _booking
                  ? l.staysBooking
                  : l.flightsBook(formatMoney(total, tag)),
              onPressed: canBook && !_booking ? _book : null,
            )
          : TbBottomAction(
              buttonKey: const Key('stays-open-booking'),
              icon: Icons.open_in_new,
              label: l.staysOpenBookingCom,
              onPressed: () => openBookingLink(
                bookingComFor(
                  s,
                  tag,
                  hotel: (_quote?.hotel ?? widget.option.hotel).name,
                ),
              ),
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

// ---- booked --------------------------------------------------------------------------------

class StayBookedScreen extends StatelessWidget {
  const StayBookedScreen({super.key, required this.booking});
  final StayBooking booking;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final tag = _tag(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final q = booking.quote;
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false),
      bottomNavigationBar: TbBottomAction(
        buttonKey: const Key('stays-done'),
        icon: Icons.check,
        label: l.flightsDone,
        onPressed: () =>
            Navigator.of(context).popUntil((route) => route.isFirst),
      ),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            Center(
              child: CircleAvatar(
                radius: 44,
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Icon(
                  Icons.check,
                  size: 44,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(height: TbSpace.gap),
            BalancedText(
              l.flightsBooked,
              key: const Key('stays-booked'),
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                fontVariations: const [FontVariation('wght', 700)],
              ),
            ),
            const SizedBox(height: TbSpace.gap),
            if (booking.test) ...[
              TbNotice(
                message: l.staysTestBooking,
                icon: Icons.science_outlined,
              ),
              const SizedBox(height: TbSpace.gap),
            ],
            _Card(
              children: [
                Text(l.flightsReference, style: theme.textTheme.titleSmall),
                Row(
                  children: [
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: SelectableText(
                          booking.reference,
                          key: const Key('stays-reference'),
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
                      key: const Key('stays-copy'),
                      tooltip: l.flightsCopy,
                      icon: const Icon(Icons.copy_outlined),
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
                Text(
                  l.staysReferenceHint,
                  style: theme.textTheme.bodySmall?.copyWith(color: muted),
                ),
              ],
            ),
            const SizedBox(height: TbSpace.gap),
            TbRowGroup(
              children: [
                TbRow(
                  icon: Icons.hotel_outlined,
                  title: q.hotel.name,
                  subtitle: q.hotel.address,
                ),
                TbRow(
                  icon: Icons.date_range_outlined,
                  title:
                      '${_dateLong(q.checkIn, tag)} – ${_dateLong(q.checkOut, tag)}',
                  subtitle: [
                    if (q.hotel.checkInAfter case final t?)
                      l.staysCheckInAfter(t),
                    if (q.hotel.checkOutBefore case final t?)
                      l.staysCheckOutBefore(t),
                  ].join(kDotSeparator),
                ),
                TbRow(
                  icon: Icons.payments_outlined,
                  title: l.flightsTotalPaid,
                  value: formatMoney(booking.total, tag),
                  subtitle: q.dueAtProperty == null
                      ? null
                      : l.staysDueAtHotel(formatMoney(q.dueAtProperty!, tag)),
                ),
              ],
            ),
            const SizedBox(height: TbSpace.gap),
            TbNotice(
              message: l.flightsSavedWallet,
              messageKey: const Key('stays-saved-wallet'),
              icon: Icons.wallet_outlined,
              tone: TbNoticeTone.info,
            ),
          ],
        ),
      ),
    );
  }
}
