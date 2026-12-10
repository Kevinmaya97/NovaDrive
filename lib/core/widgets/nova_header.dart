import 'package:clock/clock.dart';

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../theme/nova_theme.dart';
import 'nova_widgets.dart';
import '../../data/nova_database.dart';

class NovaHeader extends ConsumerWidget {
  const NovaHeader({super.key, this.vehicle = false});
  final bool vehicle;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reminders =
        ref.watch(maintenanceProvider).value ?? <MaintenanceRecord>[];
    final odometer = ref.watch(vehicleProvider).value?.odometer;
    final pending = reminders.any(
      (m) =>
          m.completedAt == null &&
          ((m.dueAt != null && m.dueAt!.difference(clock.now()).inDays <= 30) ||
              (odometer != null &&
                  m.dueOdometer != null &&
                  m.dueOdometer! - odometer <= 1500)),
    );
    return Row(
      children: [
        const NovaMark(),
        const SizedBox(width: 9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1.2,
                  ),
                  children: [
                    TextSpan(
                      text: 'Nova',
                      style: TextStyle(color: NovaColors.text),
                    ),
                    TextSpan(
                      text: 'Driver',
                      style: TextStyle(color: NovaColors.emerald),
                    ),
                  ],
                ),
              ),
              const Text(
                'Conduce inteligente. Gana más',
                style: TextStyle(fontSize: 10, color: NovaColors.textSecondary),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        NovaIconButton(
          icon: Icons.notifications_none_rounded,
          badge: pending,
          onPressed: () => context.go('/vehicle'),
        ),
        const SizedBox(width: 5),
        NovaIconButton(
          icon: vehicle
              ? Icons.settings_outlined
              : Icons.person_outline_rounded,
          onPressed: () => context.go('/more'),
        ),
      ],
    );
  }
}

class NovaMark extends StatelessWidget {
  const NovaMark({super.key, this.size = 38});
  final double size;
  @override
  Widget build(BuildContext context) => SizedBox(
    width: size * 37 / 38,
    height: size,
    child: CustomPaint(painter: _RoadPainter()),
  );
}

class _RoadPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 37, size.height / 38);
    final rect = const Rect.fromLTWH(0, 0, 37, 38);
    final gradient = const LinearGradient(
      colors: [NovaColors.bright, NovaColors.emeraldDark],
      begin: Alignment.topRight,
      end: Alignment.bottomLeft,
    ).createShader(rect);
    final road = Paint()
      ..shader = gradient
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 7;
    final p = Path()
      ..moveTo(3, 31)
      ..cubicTo(12, 14, 20, 3, 33, 5);
    canvas.drawPath(p, road);
    final road2 = Paint()
      ..color = NovaColors.emerald
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 4;
    canvas.drawPath(
      Path()
        ..moveTo(20, 32)
        ..quadraticBezierTo(27, 15, 35, 10),
      road2,
    );
    final dashed = Paint()
      ..color = NovaColors.bright
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(24, 29), Offset(26, 25), dashed);
    canvas.drawLine(Offset(29, 19), Offset(31, 15), dashed);
    canvas.drawArc(
      Rect.fromLTWH(29, 4, 6, 6),
      -math.pi / 2,
      math.pi / 2,
      false,
      dashed,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
