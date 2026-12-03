import 'dart:math' as math;

import 'package:fleet_client/fleet_client.dart';
import 'package:material_ui/material_ui.dart';

import '../util/format.dart';

/// Temperature chart with the allowed range marked.
/// Drawn by hand (CustomPainter), without a chart library.
class TemperatureChart extends StatelessWidget {
  const TemperatureChart({
    super.key,
    required this.readings,
    required this.minTemperature,
    required this.maxTemperature,
  });

  final List<TelemetryReading> readings;
  final double minTemperature;
  final double maxTemperature;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: 220,
      child: CustomPaint(
        size: Size.infinite,
        painter: _ChartPainter(
          readings: readings,
          minTemperature: minTemperature,
          maxTemperature: maxTemperature,
          lineColor: theme.colorScheme.primary,
          bandColor: const Color(0xFF2E7D32),
          alarmColor: const Color(0xFFC62828),
          gridColor: theme.colorScheme.outlineVariant,
          labelStyle: theme.textTheme.bodySmall!.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _ChartPainter extends CustomPainter {
  _ChartPainter({
    required this.readings,
    required this.minTemperature,
    required this.maxTemperature,
    required this.lineColor,
    required this.bandColor,
    required this.alarmColor,
    required this.gridColor,
    required this.labelStyle,
  });

  final List<TelemetryReading> readings;
  final double minTemperature;
  final double maxTemperature;
  final Color lineColor;
  final Color bandColor;
  final Color alarmColor;
  final Color gridColor;
  final TextStyle labelStyle;

  static const _left = 48.0;
  static const _right = 8.0;
  static const _top = 8.0;
  static const _bottom = 22.0;

  @override
  void paint(Canvas canvas, Size size) {
    if (readings.isEmpty) return;

    final plot = Rect.fromLTRB(
      _left,
      _top,
      size.width - _right,
      size.height - _bottom,
    );

    // The Y axis covers the thresholds and all readings, with a 1 °C margin.
    final temps = readings.map((r) => r.temperature);
    final lo = math.min(minTemperature, temps.reduce(math.min)) - 1;
    final hi = math.max(maxTemperature, temps.reduce(math.max)) + 1;
    double y(double v) => plot.bottom - (v - lo) / (hi - lo) * plot.height;

    final t0 = readings.first.recordedAt.millisecondsSinceEpoch;
    final t1 = readings.last.recordedAt.millisecondsSinceEpoch;
    final span = math.max(1, t1 - t0);
    double x(TelemetryReading r) => readings.length == 1
        ? plot.center.dx
        : plot.left +
            (r.recordedAt.millisecondsSinceEpoch - t0) / span * plot.width;

    // Horizontal grid with labels.
    final grid = Paint()
      ..color = gridColor
      ..strokeWidth = 1;
    const steps = 4;
    for (var i = 0; i <= steps; i++) {
      final v = lo + (hi - lo) * i / steps;
      final gy = y(v);
      canvas.drawLine(Offset(plot.left, gy), Offset(plot.right, gy), grid);
      _label(canvas, formatTemperature(v), Offset(0, gy - 7), width: _left - 6);
    }

    // Allowed temperature range.
    canvas.drawRect(
      Rect.fromLTRB(plot.left, y(maxTemperature), plot.right, y(minTemperature)),
      Paint()..color = bandColor.withValues(alpha: 0.08),
    );
    final threshold = Paint()
      ..color = bandColor.withValues(alpha: 0.5)
      ..strokeWidth = 1;
    for (final v in [minTemperature, maxTemperature]) {
      canvas.drawLine(Offset(plot.left, y(v)), Offset(plot.right, y(v)), threshold);
    }

    // Readings line.
    final path = Path();
    for (var i = 0; i < readings.length; i++) {
      final p = Offset(x(readings[i]), y(readings[i].temperature));
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = lineColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeJoin = StrokeJoin.round,
    );

    // Out-of-range readings as red dots.
    final alarm = Paint()..color = alarmColor;
    for (final r in readings) {
      if (r.temperature > maxTemperature || r.temperature < minTemperature) {
        canvas.drawCircle(Offset(x(r), y(r.temperature)), 3, alarm);
      }
    }

    // Time of the first and last reading under the axis.
    final labelY = plot.bottom + 4;
    _label(canvas, formatTime(readings.first.recordedAt),
        Offset(plot.left, labelY),
        width: 60, align: TextAlign.left);
    _label(canvas, formatTime(readings.last.recordedAt),
        Offset(plot.right - 60, labelY),
        width: 60, align: TextAlign.right);
  }

  void _label(
    Canvas canvas,
    String text,
    Offset offset, {
    double width = 80,
    TextAlign align = TextAlign.right,
  }) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: labelStyle),
      textAlign: align,
      textDirection: TextDirection.ltr,
    )..layout(minWidth: width, maxWidth: width);
    painter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(_ChartPainter old) =>
      old.readings != readings ||
      old.minTemperature != minTemperature ||
      old.maxTemperature != maxTemperature ||
      old.lineColor != lineColor;
}
