import '../l10n/app_localizations.dart';
import 'models.dart';

/// A traveler's name as shown: "You" for the phone's owner, and the label in
/// brackets when there is one, so two people called Maya stay distinct.
String travelerName(AppLocalizations l, Traveler t) {
  final name = t.isSelf ? l.travelerYou : (t.name ?? '?');
  final label = t.label;
  final age = t.childAge;
  final tag = [
    if (label != null && label.isNotEmpty) label,
    if (age != null) l.travelerChildAgeShort(age),
  ].join(', ');
  return tag.isEmpty ? name : '$name ($tag)';
}
