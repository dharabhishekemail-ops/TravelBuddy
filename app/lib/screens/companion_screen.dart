import 'package:material_ui/material_ui.dart';

import '../theme/tb_layout.dart';
import '../guide/guide_face.dart';
import '../guide/guide_screen.dart';
import '../guide/visemes.dart';
import '../kids/child_card_book.dart';
import '../kids/child_card_screens.dart';
import '../guide/conversation_screen.dart';
import '../l10n/app_localizations.dart';
import '../guide/guide_name.dart';
import '../medication/medication_screens.dart';
import '../theme/tb_theme.dart';
import '../trips/trip_book.dart';
import 'trip_screen.dart';

/// Today (direction B, "night, face to face"): the guide's face first, then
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

    Widget tile(String key, IconData icon, String label, Widget screen) =>
        Expanded(
          child: Material(
            color: theme.colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(18),
            child: InkWell(
              key: Key(key),
              borderRadius: BorderRadius.circular(18),
              onTap: () =>
                  Navigator.of(context)
                      .push(MaterialPageRoute<void>(builder: (_) => screen)),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 72),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icon, color: theme.colorScheme.onSurface),
                      const SizedBox(height: 6),
                      Text(
                        label,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.labelMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );

    return ListView(
      padding: kPagePadding,
      children: [
        // A shortcut for sighted people: screen readers get the same action
        // once, from the "Meet your guide" button below, and hear the
        // picture's AI label here (CON-01).
        Semantics(
          image: true,
          label: '${guideNameOf(context)}, ${l.aiGuideLabel}',
          excludeSemantics: true,
          child: GestureDetector(
            key: const Key('today-guide'),
            onTap: () => _openGuide(context),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: AspectRatio(
                aspectRatio: 1.15,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ColoredBox(
                        color: theme.colorScheme.surfaceContainer,
                        child: const GuideFace(mouth: Viseme.rest),
                      ),
                    ),
                    PositionedDirectional(
                      start: 14,
                      top: 14,
                      child: _Chip(
                        dot: TbColors.sunset,
                        text: '${guideNameOf(context)} · ${l.aiGuideLabel}',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: TbSpace.gap),
        Text(
          l.aiDisclosure,
          key: const Key('ai-disclosure'),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: TbSpace.section),
        Text(
          active?.title ?? (choose ? l.todayPickTrip : l.todayNoTrip),
          key: const Key('companion-trip'),
          style: theme.textTheme.headlineMedium,
          textScaler: headingScaler(context),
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
        const SizedBox(height: TbSpace.section),
        FilledButton(
          key: const Key('today-primary'),
          onPressed: active == null && !choose
              ? () => TripScreen.openEditor(context)
              : onOpenTrips,
          child: Text(
            active != null
                ? l.todaySeeTrip
                : choose
                ? l.todayChooseTrip
                : l.todayStartTrip,
          ),
        ),
        const SizedBox(height: TbSpace.gap),
        OutlinedButton.icon(
          key: const Key('today-hear'),
          icon: const Icon(Icons.record_voice_over_outlined),
          label: Text(l.navTalk(guideNameOf(context))),
          onPressed: () => _openGuide(context),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            // The Interpreter needs the server (Lina's live voice).
            if (linaServer case final server?) ...[
              tile(
                'open-interpreter',
                Icons.translate,
                l.screenInterpreter,
                ConversationScreen(worker: server, interpreter: true),
              ),
              const SizedBox(width: 8),
            ],
            tile(
              'today-medicine',
              Icons.medication_outlined,
              l.medTitle,
              const MedicationListScreen(),
            ),
            if (hasChildCards) ...[
              const SizedBox(width: 8),
              tile(
                'today-child-cards',
                Icons.child_care,
                l.childCardsTitle,
                const ChildCardListScreen(),
              ),
            ],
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
        Text(
          text,
          style: Theme.of(context).textTheme.labelMedium
              ?.copyWith(color: TbColors.text),
        ),
      ],
    ),
  );
}
