import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/action_registry.dart';
import '../guide/guide_name.dart';
import '../l10n/app_localizations.dart';
import '../theme/tb_layout.dart';
import '../widgets/run_safely.dart';
import '../widgets/tb_page.dart';
import '../widgets/tb_rows.dart';
import 'trip_book.dart';

/// Opens a source link in the phone's browser; replaceable in tests.
Future<bool> Function(Uri uri) openPlanSource = (uri) =>
    launchUrl(uri, mode: LaunchMode.externalApplication);

/// The plan Lina researched with the traveler (AGT-01, AGT-02): what she
/// said, kept with the trip - summary, getting there, each day, and the
/// pages it came from, with the day it was made and a reminder that places,
/// times and prices change.  Shown exactly as saved, never rewritten.
class TripPlanScreen extends StatelessWidget {
  const TripPlanScreen({super.key, required this.tripId});
  final String tripId;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final trip = TripScope.of(context).trip(tripId);
    final plan = trip?.plan;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    if (trip == null || plan == null) {
      // The plan was removed (by Lina, or with its trip) while this page was
      // open: say so and what to do, never a blank page.
      return Scaffold(
        appBar: AppBar(title: PageTitle(l.tripPlan)),
        body: PageColumn(
          child: ListView(
            padding: kPagePadding,
            children: [
              TbEmptyState(
                key: const Key('plan-none'),
                icon: Icons.map_outlined,
                title: l.planNone,
                body: l.planNoneBody(guideNameOf(context)),
              ),
            ],
          ),
        ),
      );
    }
    final made = MaterialLocalizations.of(context)
        .formatMediumDate(plan.madeAt.toLocal());
    Widget card(Widget child) => Material(
      color: theme.colorScheme.surfaceContainer,
      borderRadius: BorderRadius.circular(22),
      child: Padding(padding: const EdgeInsets.all(18), child: child),
    );

    return Scaffold(
      appBar: AppBar(title: PageTitle(l.tripPlan)),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            Text(trip.title, style: muted),
            if (plan.summary.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                plan.summary,
                key: const Key('plan-summary'),
                style: theme.textTheme.headlineSmall,
              ),
            ],
            if (plan.gettingThere.isNotEmpty) ...[
              const SizedBox(height: TbSpace.section),
              TbSectionLabel(l.planGettingThere),
              card(
                Text(
                  plan.gettingThere,
                  key: const Key('plan-getting-there'),
                  style: theme.textTheme.bodyLarge,
                ),
              ),
            ],
            for (final (i, day) in plan.days.indexed) ...[
              const SizedBox(height: TbSpace.gap),
              card(
                Column(
                  key: Key('plan-day-${i + 1}'),
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        l.planDay(i + 1),
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(day, style: theme.textTheme.bodyLarge),
                  ],
                ),
              ),
            ],
            if (plan.sources.isNotEmpty) ...[
              const SizedBox(height: TbSpace.section),
              TbSectionLabel(l.planSources),
              TbRowGroup(
                children: [
                  for (final (i, url) in plan.sources.indexed)
                    TbRow(
                      key: Key('plan-source-$i'),
                      icon: Icons.public,
                      title: Uri.parse(url).host.replaceFirst('www.', ''),
                      onTap: () => openPlanSource(Uri.parse(url)),
                    ),
                ],
              ),
            ],
            const SizedBox(height: TbSpace.gap),
            Text(
              l.planNote(guideNameOf(context), made),
              key: const Key('plan-note'),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: TbSpace.gap),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                key: const Key('plan-remove'),
                icon: const Icon(Icons.delete_outline),
                label: Text(l.planRemove),
                onPressed: () => runSafely(context, () async {
                  final navigator = Navigator.of(context);
                  final r = await ActionScope.of(
                    context,
                  ).perform('trip.setPlan', {'tripId': tripId, 'clear': true});
                  navigator.maybePop();
                  return r;
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
