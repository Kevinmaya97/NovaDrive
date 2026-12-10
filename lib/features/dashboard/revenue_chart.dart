import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/formatters.dart';
import '../../core/theme/nova_theme.dart';

class RevenueChart extends StatefulWidget {
  const RevenueChart({super.key, required this.days, required this.values});
  final List<DateTime> days;
  final List<double> values;
  @override
  State<RevenueChart> createState() => _RevenueChartState();
}

class _RevenueChartState extends State<RevenueChart> {
  int? selected;
  @override
  Widget build(BuildContext context) {
    if (widget.values.every((v) => v == 0)) {
      return const SizedBox(
        height: 90,
        child: Center(
          child: Text(
            'Registra tu primera carrera para ver tus ingresos.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: NovaColors.textSecondary),
          ),
        ),
      );
    }
    return LayoutBuilder(
      builder: (context, c) => GestureDetector(
        onTapDown: (details) {
          final plotWidth = c.maxWidth - 48;
          final x = details.localPosition.dx - 43;
          setState(() => selected = ((x / plotWidth) * 7).floor().clamp(0, 6));
        },
        child: SizedBox(
          height: 183,
          child: CustomPaint(
            painter: _ChartPainter(widget.days, widget.values, selected),
            child: const SizedBox.expand(),
          ),
        ),
      ),
    );
  }
}

class _ChartPainter extends CustomPainter {
  _ChartPainter(this.days, this.values, this.selected);
  final List<DateTime> days;
  final List<double> values;
  final int? selected;

  @override
  void paint(Canvas canvas, Size size) {
    const left = 44.0;
    const top = 12.0;
    const bottom = 34.0;
    final width = size.width - left - 5;
    final height = size.height - top - bottom;
    final maxValue = values.fold<double>(0, math.max);
    final scale = _niceMaximum(maxValue);
    final grid = Paint()
      ..color = NovaColors.border.withValues(alpha: .75)
      ..strokeWidth = 1;

    for (var i = 0; i <= 4; i++) {
      final y = top + height * i / 4;
      canvas.drawLine(Offset(left, y), Offset(size.width, y), grid);
      final v = scale * (4 - i) / 4;
      _text(
        canvas,
        v >= 1000 ? '\$${(v / 1000).round()}K' : money(v.round()),
        Offset(left - 5, y - 8),
        10,
        NovaColors.textSecondary,
        TextAlign.right,
        width: left - 8,
      );
    }

    final step = width / 7;
    final points = <Offset>[];
    for (var i = 0; i < 7; i++) {
      final x = left + step * (i + .5);
      final value = values[i].clamp(0, double.infinity);
      final y = top + height * (1 - value / scale);
      final barWidth = math.min(36.0, step * .68);
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTRB(x - barWidth / 2, y, x + barWidth / 2, top + height),
        const Radius.circular(7),
      );
      final bar = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            i == 6 ? NovaColors.bright : const Color(0xFF16B98C),
            const Color(0xFF0A4B49),
          ],
        ).createShader(rect.outerRect);
      canvas.drawRRect(rect, bar);
      points.add(Offset(x, y));
      _text(
        canvas,
        dayLabel(days[i]).substring(0, 3),
        Offset(x - step / 2, size.height - 31),
        10,
        i == 6 ? NovaColors.bright : NovaColors.textSecondary,
        TextAlign.center,
        width: step,
      );
      _text(
        canvas,
        '${days[i].day}',
        Offset(x - step / 2, size.height - 18),
        10,
        i == 6 ? NovaColors.bright : NovaColors.textSecondary,
        TextAlign.center,
        width: step,
      );
    }
    final line = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length; i++) {
      final mid = (points[i - 1].dx + points[i].dx) / 2;
      line.cubicTo(
        mid,
        points[i - 1].dy,
        mid,
        points[i].dy,
        points[i].dx,
        points[i].dy,
      );
    }
    canvas.drawPath(
      line,
      Paint()
        ..color = NovaColors.bright
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
    for (var i = 0; i < points.length; i++) {
      canvas.drawCircle(
        points[i],
        i == selected ? 4 : 2.7,
        Paint()..color = NovaColors.text,
      );
      if (i == selected) {
        final label = money(values[i]);
        final badgeWidth = math.max(56.0, label.length * 7.5);
        final x = (points[i].dx - badgeWidth / 2).clamp(
          left,
          size.width - badgeWidth,
        );
        final y = math.max(0.0, points[i].dy - 29);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x, y, badgeWidth, 21),
            const Radius.circular(7),
          ),
          Paint()..color = NovaColors.backgroundSecondary,
        );
        _text(
          canvas,
          label,
          Offset(x, y + 4),
          11,
          NovaColors.bright,
          TextAlign.center,
          width: badgeWidth,
        );
      }
    }
  }

  double _niceMaximum(double max) {
    if (max <= 1000) return 1000;
    final magnitude = math
        .pow(10, (math.log(max) / math.ln10).floor())
        .toDouble();
    return (max / magnitude).ceil() * magnitude;
  }

  void _text(
    Canvas canvas,
    String value,
    Offset position,
    double size,
    Color color,
    TextAlign align, {
    double? width,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: value,
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: size,
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
      textDirection: TextDirection.ltr,
      textAlign: align,
    )..layout(minWidth: width ?? 0, maxWidth: width ?? double.infinity);
    painter.paint(canvas, position);
  }

  @override
  bool shouldRepaint(covariant _ChartPainter oldDelegate) =>
      oldDelegate.values != values || oldDelegate.selected != selected;
}
