/// When today's conversations are used up (REV-02, SAF-01): Lina is not
/// silent.  The screen says when new conversations start, in the
/// traveller's own time, and opens what works without a conversation:
/// emergency numbers, the wallet and today's plan, all offline.
library;

import 'package:material_ui/material_ui.dart';

import '../core/action_registry.dart';
import '../core/actions.dart';
import '../l10n/app_localizations.dart';
import '../theme/tb_layout.dart';

/// The server's day ends at midnight UTC; the next start in local time.
DateTime nextAllowance(DateTime now) {
  final u = now.toUtc();
  return DateTime.utc(u.year, u.month, u.day + 1).toLocal();
}

class TalkLimitCard extends StatelessWidget {
  const TalkLimitCard({super.key, this.now});

  /// For tests; the clock otherwise.
  final DateTime Function()? now;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final at = nextAllowance((now ?? DateTime.now)());
    final time = MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay.fromDateTime(at),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );
    Widget go(String key, IconData icon, String label, AppScreen screen) =>
        Padding(
          padding: const EdgeInsets.only(top: TbSpace.gap),
          child: OutlinedButton.icon(
            key: Key(key),
            icon: Icon(icon),
            label: Text(label),
            style: OutlinedButton.styleFrom(
              alignment: AlignmentDirectional.centerStart,
              minimumSize: const Size.fromHeight(52),
            ),
            onPressed: () => ActionScope.of(context).invoke('app.open', {
              'screen': screen.name,
            }, origin: ActionOrigin.traveler),
          ),
        );
    return Card(
      key: const Key('talk-limit'),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(TbSpace.card),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.talkLimitNext(time),
              key: const Key('talk-limit-next'),
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: TbSpace.gap),
            Text(
              l.talkLimitStill,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            go(
              'talk-limit-help',
              Icons.emergency_outlined,
              l.talkLimitHelp,
              AppScreen.help,
            ),
            go(
              'talk-limit-wallet',
              Icons.confirmation_number_outlined,
              l.talkLimitWallet,
              AppScreen.wallet,
            ),
            go(
              'talk-limit-today',
              Icons.today_outlined,
              l.talkLimitToday,
              AppScreen.today,
            ),
          ],
        ),
      ),
    );
  }
}
