import 'package:flutter/foundation.dart';

import '../../l10n/app_localizations.dart';

/// A quick "Send later" choice.
@immutable
class SchedulePreset {
  const SchedulePreset(this.id, this.label, this.at);
  final String id;
  final String label;

  /// Local wall-clock time to send at.
  final DateTime at;
}

DateTime _local(DateTime value) => value.isUtc ? value.toLocal() : value;

/// Presets relative to [now]: in 30 minutes, tonight 6 pm (until 5:55 pm),
/// tomorrow 9 am and Monday 9 am (skipped when Monday is tomorrow).
///
/// Calendar presets are built from local date fields (`DateTime(y, m, d + n,
/// h)`), never by adding 24-hour durations, so they stay at the intended
/// wall-clock time across daylight-saving changes. "In 30 minutes" is an
/// absolute duration.
List<SchedulePreset> schedulePresets(
  DateTime now, {
  ParallaxLocalizations? l10n,
}) {
  final loc = l10n ?? ParallaxLocalizations.current;
  final local = _local(now);
  final presets = <SchedulePreset>[
    SchedulePreset(
      'in_30_minutes',
      loc.t('scheduled_preset_30m'),
      local.add(const Duration(minutes: 30)),
    ),
  ];
  final tonight = DateTime(local.year, local.month, local.day, 18);
  if (tonight.isAfter(local.add(const Duration(minutes: 5)))) {
    presets.add(
      SchedulePreset('tonight', loc.t('scheduled_preset_tonight'), tonight),
    );
  }
  presets.add(
    SchedulePreset(
      'tomorrow_morning',
      loc.t('scheduled_preset_tomorrow'),
      DateTime(local.year, local.month, local.day + 1, 9),
    ),
  );
  // Next Monday strictly after today (a week ahead on a Monday).
  var days = (DateTime.monday - local.weekday) % DateTime.daysPerWeek;
  if (days == 0) days = DateTime.daysPerWeek;
  if (days > 1) {
    presets.add(
      SchedulePreset(
        'monday_morning',
        loc.t('scheduled_preset_monday'),
        DateTime(local.year, local.month, local.day + days, 9),
      ),
    );
  }
  return presets;
}

/// Combines a picked date and time into a local wall-clock time.
DateTime combineDateAndTime(DateTime date, int hour, int minute) =>
    DateTime(date.year, date.month, date.day, hour, minute);

const _weekdayKeys = [
  'scheduled_weekday_mon',
  'scheduled_weekday_tue',
  'scheduled_weekday_wed',
  'scheduled_weekday_thu',
  'scheduled_weekday_fri',
  'scheduled_weekday_sat',
  'scheduled_weekday_sun',
];
const _monthKeys = [
  'scheduled_month_jan',
  'scheduled_month_feb',
  'scheduled_month_mar',
  'scheduled_month_apr',
  'scheduled_month_may',
  'scheduled_month_jun',
  'scheduled_month_jul',
  'scheduled_month_aug',
  'scheduled_month_sep',
  'scheduled_month_oct',
  'scheduled_month_nov',
  'scheduled_month_dec',
];

/// `9:05 am`.
String formatClockTime(DateTime value, {ParallaxLocalizations? l10n}) {
  final loc = l10n ?? ParallaxLocalizations.current;
  final local = _local(value);
  final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
  final minute = local.minute.toString().padLeft(2, '0');
  final period = local.hour < 12
      ? loc.t('scheduled_am')
      : loc.t('scheduled_pm');
  return '$hour:$minute $period';
}

/// "Today, 6:00 pm", "Tomorrow, 9:00 am", "Mon 16 Nov, 9:00 am" (with the
/// year when it differs). Day distance uses calendar dates, so it is not
/// skewed by a 23- or 25-hour daylight-saving day.
String describeSendTime(
  DateTime when, {
  required DateTime now,
  ParallaxLocalizations? l10n,
}) {
  final loc = l10n ?? ParallaxLocalizations.current;
  final target = _local(when);
  final today = _local(now);
  final days = DateTime.utc(
    target.year,
    target.month,
    target.day,
  ).difference(DateTime.utc(today.year, today.month, today.day)).inDays;
  final time = formatClockTime(target, l10n: loc);
  if (days == 0) return loc.t('scheduled_today_time', {'time': time});
  if (days == 1) return loc.t('scheduled_tomorrow_time', {'time': time});
  final weekday = loc.t(_weekdayKeys[target.weekday - 1]);
  final month = loc.t(_monthKeys[target.month - 1]);
  if (target.year == today.year) {
    return loc.t('scheduled_date_time', {
      'weekday': weekday,
      'day': target.day,
      'month': month,
      'time': time,
    });
  }
  return loc.t('scheduled_date_year_time', {
    'weekday': weekday,
    'day': target.day,
    'month': month,
    'year': target.year,
    'time': time,
  });
}

/// "30 minutes", "24 hours", "7 days" for homeserver limits.
String describeDuration(Duration value, {ParallaxLocalizations? l10n}) {
  final loc = l10n ?? ParallaxLocalizations.current;
  if (value.inDays >= 2 && value.inHours % 24 == 0) {
    return loc.t('scheduled_duration_days', {'count': value.inDays});
  }
  if (value.inHours >= 1 && value.inMinutes % 60 == 0) {
    return loc.t('scheduled_duration_hours', {'count': value.inHours});
  }
  if (value.inMinutes >= 1) {
    return loc.t('scheduled_duration_minutes', {'count': value.inMinutes});
  }
  return loc.t('scheduled_duration_seconds', {'count': value.inSeconds});
}
