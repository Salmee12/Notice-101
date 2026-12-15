import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

/// "Just now", "5 min ago", "2 h ago", "Yesterday", "Mon", then "12 Dec",
/// in the current language (with Bangla digits in Bangla).
String timeAgo(BuildContext context, DateTime time, {DateTime? now}) {
  final current = now ?? DateTime.now();
  final language = context.locale.languageCode;
  final elapsed = current.difference(time);
  // UTC dates, so a daylight-saving change cannot make a day 23 hours long.
  final days = DateTime.utc(
    current.year,
    current.month,
    current.day,
  ).difference(DateTime.utc(time.year, time.month, time.day)).inDays;

  String count(int n) => NumberFormat.decimalPattern(language).format(n);

  if (elapsed.inMinutes < 1) return context.tr('time.just_now');
  if (elapsed.inHours < 1) {
    return context.tr('time.minutes_ago', args: [count(elapsed.inMinutes)]);
  }
  if (days == 0) {
    return context.tr('time.hours_ago', args: [count(elapsed.inHours)]);
  }
  if (days == 1) return context.tr('time.yesterday');
  return DateFormat(days < 7 ? 'E' : 'd MMM', language).format(time);
}
