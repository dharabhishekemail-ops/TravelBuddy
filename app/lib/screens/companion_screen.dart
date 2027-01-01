import 'package:material_ui/material_ui.dart';

import '../theme/tb_fit.dart';
import '../theme/tb_layout.dart';
import '../guide/guide_face.dart';
import '../guide/guide_screen.dart';
import '../guide/visemes.dart';
import '../kids/child_card_book.dart';
import '../kids/child_card_screens.dart';
import '../guide/conversation_screen.dart';
import '../guide/lina_call.dart';
import '../l10n/app_localizations.dart';
import '../guide/guide_name.dart';
import '../medication/medication_screens.dart';
import '../theme/tb_theme.dart';
import '../trips/trip_book.dart';
import '../widgets/tb_rows.dart';
import 'trip_screen.dart';

/// Today (direction B, "calm dark"): the guide's face first, then
/// what matters now and one clear next step (CON-01, HUM-01, UX-01).  Shows
/// only what the app knows: the active trip and its dates, never invented
/// live information.  Conversation arrives in WP-11.
class CompanionScreen extends StatelessWidget {
  const CompanionScreen({super.key, required this.onOpenTrips});

  /// Switches the shell to the Trips tab.
  final VoidCallback onOpenTrips;

  void _openGuide(BuildContext context) => openGuide(context);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final ml = MaterialLocalizations.of(context);
    final book = TripScope.of(context);
    final active = book.active;
    // Trips exist but none is chosen: ask which, never "no trip".
    final choose = active == null && book.trips.isNotEmpty;
    final hasChildCards = ChildCardScope.maybeOf(context) != null;
    final when = active == null
        ? null
        : active.hasDates
        ? l.tripDatesRange(
            ml.formatMediumDate(active.start!.toUtcDateTime()),
            ml.formatMediumDate(active.end!.toUtcDateTime()),
          )
        : l.tripDatesNotSet;

    void push(Widget screen) =>
        Navigator.of(context)
            .push(MaterialPageRoute<void>(builder: (_) => screen));

    return ListView(
      padding: kPagePadding,
      children: [
        // Lina first (direction B): her face, the AI label on it, and the
        // one gold button on the page.  The picture is a shortcut for sighted
        // people; screen readers hear its AI label and get the action once,
        // from the button (CON-01).
        Material(
          color: theme.colorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(28),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                image: true,
                label: '${guideNameOf(context)}, ${l.aiGuideLabel}',
                excludeSemantics: true,
                child: GestureDetector(
                  key: const Key('today-guide'),
                  onTap: () => _openGuide(context),
                  child: AspectRatio(
                    aspectRatio: 1.25,
                    child: Stack(
                      children: [
                        const Positioned.fill(
                          child: GuideFace(mouth: Viseme.rest),
                        ),
                        PositionedDirectional(
                          start: 14,
                          top: 14,
                          end: 14,
                          child: Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: _Chip(
                              dot: TbColors.live,
                              text:
                                  '${guideNameOf(context)} · ${l.aiGuideLabel}',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(TbSpace.card),
                child: FilledButton.icon(
                  key: const Key('today-hear'),
                  icon: const Icon(Icons.record_voice_over_outlined),
                  label: TbFitText(
                    l.navTalk(guideNameOf(context)),
                    textAlign: TextAlign.center,
                  ),
                  onPressed: () => _openGuide(context),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4),
          child: Text(
            l.aiDisclosure,
            key: const Key('ai-disclosure'),
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(height: TbSpace.section),
        // The trip: tap to open it.  No trip yet: say so and offer one.
        Material(
          color: theme.colorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(22),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            key: active == null ? null : const Key('today-primary'),
            onTap: active == null ? null : onOpenTrips,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          active?.title ??
                              (choose ? l.todayPickTrip : l.todayNoTrip),
                          key: const Key('companion-trip'),
                          style: theme.textTheme.headlineSmall,
                        ),
                        if (when != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            when,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                        if (active == null) ...[
                          const SizedBox(height: 14),
                          OutlinedButton(
                            key: const Key('today-primary'),
                            onPressed: choose
                                ? onOpenTrips
                                : () => TripScreen.openEditor(context),
                            child: Text(
                              choose ? l.todayChooseTrip : l.todayStartTrip,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (active != null) ...[
                    const SizedBox(width: 8),
                    Semantics(
                      label: l.todaySeeTrip,
                      child: Icon(
                        Directionality.of(context) == TextDirection.rtl
                            ? Icons.chevron_left
                            : Icons.chevron_right,
                        color: theme.colorScheme.outline,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: TbSpace.gap),
        TbRowGroup(
          children: [
            // The Interpreter needs the server (Lina's live voice).
            if (linaServer case final server?)
              TbRow(
                key: const Key('open-interpreter'),
                icon: Icons.translate,
                title: l.screenInterpreter,
                onTap: () => openConversation(
                  context,
                  worker: server,
                  interpreter: true,
                ),
              ),
            TbRow(
              key: const Key('today-medicine'),
              icon: Icons.medication_outlined,
              title: l.medTitle,
              onTap: () => push(const MedicationListScreen()),
            ),
            if (hasChildCards)
              TbRow(
                key: const Key('today-child-cards'),
                icon: Icons.child_care,
                title: l.childCardsTitle,
                onTap: () => push(const ChildCardListScreen()),
              ),
          ],
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.dot, required this.text});
  final Color dot;
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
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
          decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(color: TbColors.text),
          ),
        ),
      ],
    ),
  );
}
