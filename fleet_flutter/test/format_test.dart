import 'package:fleet_flutter/util/format.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('temperature with a decimal comma and unit', () {
    expect(formatTemperature(4.56), '4,6 °C');
    expect(formatTemperature(-2), '-2,0 °C');
    expect(formatTemperature(null), '—');
  });

  group('formatAgo', () {
    final now = DateTime(2026, 12, 3, 12, 0, 0);

    test('no contact', () {
      expect(formatAgo(null, now: now), 'nigdy');
    });

    test('seconds, minutes, hours', () {
      expect(
        formatAgo(now.subtract(const Duration(seconds: 2)).toUtc(), now: now),
        'przed chwilą',
      );
      expect(
        formatAgo(now.subtract(const Duration(seconds: 30)).toUtc(), now: now),
        '30 s temu',
      );
      expect(
        formatAgo(now.subtract(const Duration(minutes: 5)).toUtc(), now: now),
        '5 min temu',
      );
      expect(
        formatAgo(now.subtract(const Duration(hours: 3)).toUtc(), now: now),
        '3 h temu',
      );
    });
  });
}
