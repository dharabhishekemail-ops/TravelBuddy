/// SOL-02: the arrival briefing of a trip, for landing without a connection.
///
/// Everything on it is already on the phone: the bookings for the first
/// night from the Wallet (with directions in the maps app, which may have
/// its own offline map), the destination's emergency numbers, money and
/// calling code from the registry bundled with the app, each with its
/// source and date.  Where nothing reviewed exists yet (typical fares, cash
/// and SIM, scams and customs) it says so, instead of improvising.
library;

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../location/directions.dart';
import '../registry/coverage_screen.dart' show emergencyLines;
import '../registry/dial.dart';
import '../registry/registry.dart';
import '../screens/help_screen.dart' show EmergencyCallButton;
import '../theme/tb_layout.dart';
import '../theme/tb_theme.dart' show weighted;
import '../wallet/wallet_book.dart';
import '../wallet/wallet_screens.dart' show WalletEditorScreen;
import '../widgets/tb_notice.dart';
import '../widgets/tb_rows.dart';
import 'models.dart';
import 'trip_book.dart';

/// The Wallet's bookings for a trip's first night: a booking whose dates
/// include the trip's first day (or that starts on it); with no trip dates,
/// every booking still to come.
List<WalletItem> arrivalBookings(
  Trip trip,
  List<WalletItem> items,
  CalendarDate today,
) {
  final first = trip.start;
  return [
    for (final i in items)
      if (i.kind == WalletKind.booking &&
          i.cancelledOn == null &&
          (first == null
              ? i.statusOn(today) != WalletStatus.expired
              : (i.validFrom == null || i.validFrom!.compareTo(first) <= 0) &&
                    (i.validUntil == null ||
                        i.validUntil!.compareTo(first) >= 0) &&
                    (i.validFrom != null || i.validUntil != null)))
        i,
  ]..sort(
    (a, b) => (a.validFrom?.toString() ?? '').compareTo(
      b.validFrom?.toString() ?? '',
    ),
  );
}

/// A currency as a traveller reads it: its symbol and code ("¥ · JPY").
String currencyText(Currency c, Locale locale) {
  String symbol;
  try {
    symbol = NumberFormat.simpleCurrency(
      locale: locale.toString(),
      name: c.code,
    ).currencySymbol;
  } on Object {
    symbol = c.code;
  }
  return symbol == c.code ? c.code : '$symbol$kDotSeparator${c.code}';
}

class ArrivalScreen extends StatefulWidget {
  const ArrivalScreen({super.key, required this.tripId, this.openDialer});

  final String tripId;

  /// Opens the dialer; tests replace it.
  final Future<bool> Function(Uri uri)? openDialer;

  @override
  State<ArrivalScreen> createState() => _ArrivalScreenState();
}

class _ArrivalScreenState extends State<ArrivalScreen> {
  late final Future<Registry> _registry = Registry.load();

  void _push(Widget page) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final trip = TripScope.of(context).trip(widget.tripId);
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.arrivalTitle)),
      body: PageColumn(
        child: FutureBuilder<Registry>(
          future: _registry,
          builder: (context, snap) => ListView(
            key: const Key('arrival-list'),
            padding: kPagePadding,
            children: trip == null
                ? const []
                : _content(context, l, trip, snap.data, snap.hasError),
          ),
        ),
      ),
    );
  }

  List<Widget> _content(
    BuildContext context,
    AppLocalizations l,
    Trip trip,
    Registry? registry,
    bool failed,
  ) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final small = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    Widget heading(String text) => Padding(
      padding: const EdgeInsets.only(bottom: TbSpace.gap),
      child: Semantics(
        header: true,
        child: Text(
          text,
          style: weighted(theme.textTheme.titleMedium, FontWeight.w600),
        ),
      ),
    );
    final country = registry?.country(trip.destination);
    if (registry == null && !failed) {
      return const [Center(child: CircularProgressIndicator())];
    }
    if (failed) {
      return [Text(l.coverageLoadError, style: theme.textTheme.bodyMedium)];
    }
    // A trip whose country the registry does not know: say so, never guess.
    if (country == null) {
      return [
        TbNotice(
          key: const Key('arrival-no-country'),
          tone: TbNoticeTone.info,
          message: l.arrivalNoCountry,
        ),
      ];
    }
    final name = country.nameIn(locale);
    final wallet = WalletScope.maybeOf(context);
    final bookings = arrivalBookings(
      trip,
      wallet?.items ?? const [],
      CalendarDate.fromDateTime(DateTime.now()),
    );
    final em = country.emergency;
    final dial = widget.openDialer ?? launchUrl;
    final labels = {
      'general': l.emergencyAllServices,
      'police': l.emergencyPolice,
      'ambulance': l.emergencyAmbulance,
      'fire': l.emergencyFire,
    };
    return [
      Text(
        l.arrivalIn(name),
        key: const Key('arrival-title'),
        style: theme.textTheme.headlineMedium,
      ),
      const SizedBox(height: 6),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Grows with the text beside it, so it still reads at large sizes.
          Icon(
            Icons.offline_pin_outlined,
            size: MediaQuery.textScalerOf(context).scale(20).clamp(20, 34),
            color: theme.colorScheme.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              l.arrivalSaved,
              key: const Key('arrival-saved'),
              style: muted,
            ),
          ),
        ],
      ),
      const SizedBox(height: TbSpace.section),

      heading(l.arrivalStayTitle),
      if (bookings.isEmpty)
        Card(
          key: const Key('arrival-stay-none'),
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(TbSpace.card),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l.arrivalStayNone, style: muted),
                const SizedBox(height: TbSpace.gap),
                FilledButton.tonalIcon(
                  key: const Key('arrival-stay-add'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  icon: const Icon(Icons.add),
                  label: Text(l.arrivalStayAdd, textAlign: TextAlign.center),
                  onPressed: () => _push(const WalletEditorScreen()),
                ),
              ],
            ),
          ),
        )
      else
        TbRowGroup(
          children: [
            for (final b in bookings)
              TbRow(
                key: Key('arrival-stay-${b.id}'),
                icon: Icons.hotel_outlined,
                title: b.title,
                // Tapping opens directions in the maps app, which may
                // have its own offline map; the row says so.
                subtitle: [
                  if (b.notes.trim().isNotEmpty) b.notes.trim(),
                  l.arrivalDirections,
                ].join(kDotSeparator),
                onTap: () => openNearby(
                  [
                    b.title,
                    if (b.notes.trim().isNotEmpty) b.notes.trim(),
                  ].join(', '),
                  Theme.of(context).platform,
                ),
              ),
          ],
        ),
      const SizedBox(height: TbSpace.gap),
      Text(
        l.arrivalFaresNone(name),
        key: const Key('arrival-fares-none'),
        style: small,
      ),
      const SizedBox(height: TbSpace.section),

      heading(l.arrivalEmergencyTitle),
      if (!em.isKnown)
        Text(
          l.emergencyUnknown,
          key: const Key('arrival-emergency-unknown'),
          style: theme.textTheme.bodyMedium,
        )
      else ...[
        for (final line in emergencyLines(em))
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: EmergencyCallButton(
              key: Key('arrival-call-${line.dial}'),
              label: [for (final s in line.services) labels[s]!]
                  .join(kDotSeparator),
              number: line.shown,
              onPressed: () => dialNumber(context, line.dial, line.shown, dial),
            ),
          ),
        Text(
          em.status == 'reviewed'
              ? l.emergencyReviewed
              : l.emergencyUnreviewed(em.retrieved ?? l.valueUnknown),
          key: const Key('arrival-emergency-source'),
          style: small,
        ),
      ],
      const SizedBox(height: TbSpace.section),

      heading(l.arrivalMoneyTitle),
      TbRowGroup(
        children: [
          TbRow(
            key: const Key('arrival-currency'),
            icon: Icons.payments_outlined,
            title: country.currencies.isEmpty
                ? l.valueUnknown
                : country.currencies
                      .map((c) => currencyText(c, locale))
                      .join(', '),
            subtitle: l.arrivalCurrency,
          ),
          if (country.callingCode case final code?)
            TbRow(
              key: const Key('arrival-calling-code'),
              icon: Icons.dialpad,
              title: code,
              subtitle: l.arrivalCallingCode,
            ),
        ],
      ),
      const SizedBox(height: TbSpace.gap),
      Text(
        l.arrivalFacts(registry!.generatedOn),
        key: const Key('arrival-facts-date'),
        style: small,
      ),
      const SizedBox(height: TbSpace.gap),
      Text(
        l.arrivalCashSimNone(name),
        key: const Key('arrival-cash-none'),
        style: small,
      ),
      const SizedBox(height: TbSpace.section),

      heading(l.arrivalScamsTitle),
      Text(
        l.arrivalScamsNone(name),
        key: const Key('arrival-scams-none'),
        style: muted,
      ),
      const SizedBox(height: TbSpace.section),
    ];
  }
}
