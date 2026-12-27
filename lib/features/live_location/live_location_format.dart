// Small formatting helpers for live location UI.
import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';

/// "3:45 pm", or "15:45" when the device uses 24-hour time.
String formatClockTime(
  DateTime time, {
  bool use24Hour = false,
  ParallaxLocalizations? l10n,
}) {
  final local = time.toLocal();
  final minutes = local.minute.toString().padLeft(2, '0');
  if (use24Hour) {
    return '${local.hour.toString().padLeft(2, '0')}:$minutes';
  }
  final loc = l10n ?? ParallaxLocalizations.current;
  final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
  final period = local.hour < 12 ? loc.t('live_loc_am') : loc.t('live_loc_pm');
  return '$hour:$minutes $period';
}

/// End time relative to [now]: "3:45 pm", "tomorrow 1:15 am" or
/// "14/11 9:00 am".
String formatEndTime(
  DateTime end,
  DateTime now, {
  bool use24Hour = false,
  ParallaxLocalizations? l10n,
}) {
  final loc = l10n ?? ParallaxLocalizations.current;
  final local = end.toLocal();
  final today = now.toLocal();
  final clock = formatClockTime(local, use24Hour: use24Hour, l10n: loc);
  final endDay = DateTime(local.year, local.month, local.day);
  final startDay = DateTime(today.year, today.month, today.day);
  // Round: a day across a daylight-saving change is 23 or 25 hours.
  final days = (endDay.difference(startDay).inHours / 24).round();
  if (days == 0) return clock;
  if (days == 1) return loc.t('live_loc_tomorrow_time', {'time': clock});
  return loc.t('live_loc_date_time', {
    'day': local.day,
    'month': local.month,
    'time': clock,
  });
}

/// "Updated just now", "Updated 4 min ago", "Updated 2 h ago".
String formatUpdatedAgo(
  DateTime time,
  DateTime now, {
  ParallaxLocalizations? l10n,
}) {
  final loc = l10n ?? ParallaxLocalizations.current;
  final age = now.difference(time);
  if (age < const Duration(minutes: 1)) {
    return loc.t('live_loc_updated_just_now');
  }
  if (age < const Duration(hours: 1)) {
    return loc.t('live_loc_updated_min_ago', {'count': age.inMinutes});
  }
  if (age < const Duration(days: 1)) {
    return loc.t('live_loc_updated_hours_ago', {'count': age.inHours});
  }
  return loc.t('live_loc_updated_days_ago', {'count': age.inDays});
}

bool use24HourOf(BuildContext context) =>
    MediaQuery.maybeAlwaysUse24HourFormatOf(context) ?? false;

/// "1 person is sharing live location" / "3 people are sharing live location".
String peopleSharingLabel(int count, {ParallaxLocalizations? l10n}) =>
    (l10n ?? ParallaxLocalizations.current).t('live_loc_people_sharing', {
      'count': count,
    });
