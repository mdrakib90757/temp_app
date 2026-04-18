class TimeHelper {
  static DateTime getTimeInZone(String timezone) {
    final now = DateTime.now().toUtc();
    final offset = _getOffset(timezone);
    return now.add(Duration(hours: offset));
  }

  static int _getOffset(String timezone) {
    final offsets = {
      'America/New_York': -4,
      'America/Los_Angeles': -7,
      'America/Toronto': -4,
      'Europe/London': 1,
      'Europe/Paris': 2,
      'Europe/Berlin': 2,
      'Europe/Moscow': 3,
      'Europe/Zurich': 2,
      'Asia/Dubai': 4,
      'Asia/Kolkata': 5,
      'Asia/Dhaka': 6,
      'Asia/Singapore': 8,
      'Asia/Shanghai': 8,
      'Asia/Tokyo': 9,
      'Australia/Sydney': 10,
    };
    return offsets[timezone] ?? 0;
  }

  static double getOffsetFromDhaka(String timezone) {
    return _getOffset(timezone) - 6.0;
  }

  static String formatOffset(String timezone) {
    final diff = getOffsetFromDhaka(timezone);
    final sign = diff >= 0 ? '+' : '-';
    final abs = diff.abs().toInt();
    return '${sign}${abs}h 00m';
  }

  static bool isDaytime(String timezone) {
    final t = getTimeInZone(timezone);
    return t.hour >= 6 && t.hour < 20;
  }

  static String formatTime12(DateTime dt) {
    final h = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  static String getAmPm(DateTime dt) => dt.hour >= 12 ? 'PM' : 'AM';

  static String formatTime24(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  static String getSunrise(String timezone) {
    final t = getTimeInZone(timezone);
    return '06:${(t.minute % 60).toString().padLeft(2, '0')} AM';
  }

  static String getSunset(String timezone) {
    return '08:44 PM';
  }

  static double getSunProgress(String timezone) {
    final t = getTimeInZone(timezone);
    final totalMinutes = t.hour * 60 + t.minute;
    return (totalMinutes / 1440).clamp(0.0, 1.0);
  }
}
