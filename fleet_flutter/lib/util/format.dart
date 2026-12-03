/// Polish number and date formatting (no extra packages).
library;

String formatTemperature(double? value) {
  if (value == null) return '—';
  return '${value.toStringAsFixed(1).replaceAll('.', ',')} °C';
}

String _two(int n) => n.toString().padLeft(2, '0');

/// Local time, e.g. 14:05:09.
String formatTime(DateTime utc) {
  final t = utc.toLocal();
  return '${_two(t.hour)}:${_two(t.minute)}:${_two(t.second)}';
}

/// Local date and time, e.g. 03.12 14:05.
String formatDateTime(DateTime utc) {
  final t = utc.toLocal();
  return '${_two(t.day)}.${_two(t.month)} ${_two(t.hour)}:${_two(t.minute)}';
}

/// "przed chwilą", "25 s temu", "3 min temu", "2 h temu", then the date.
String formatAgo(DateTime? utc, {DateTime? now}) {
  if (utc == null) return 'nigdy';
  final diff = (now ?? DateTime.now()).difference(utc.toLocal());
  if (diff.inSeconds < 5) return 'przed chwilą';
  if (diff.inSeconds < 60) return '${diff.inSeconds} s temu';
  if (diff.inMinutes < 60) return '${diff.inMinutes} min temu';
  if (diff.inHours < 24) return '${diff.inHours} h temu';
  return formatDateTime(utc);
}
