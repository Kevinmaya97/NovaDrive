import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/theme/nova_theme.dart';
import '../../core/country_config.dart';
import '../../core/formatters.dart';
import '../../core/notifications/reminders.dart';
import '../../core/ads/nova_ads.dart';
import '../../core/widgets/nova_header.dart';
import '../../core/widgets/nova_widgets.dart';
import '../../data/nova_database.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});
  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(_open);
  }

  Future<void> _open() async {
    try {
      await ref.read(databaseProvider).customSelect('SELECT 1').get();
      final prefs = await SharedPreferences.getInstance();
      final preview =
          kDebugMode && const bool.fromEnvironment('NOVADRIVER_VISUAL_FIXTURE');
      countryPreference.value = prefs.getString('country_code') ?? 'CO';
      driverName.value = preview
          ? 'Carlos'
          : prefs.getString('driver_name') ?? '';
      currencyPreference.value = prefs.getString('currency') ?? 'COP';
      NovaReminders.instance.schedule(ref.read(databaseProvider));
      NovaAds.instance.preloadInterstitial();
      if (!mounted) return;
      context.go(
        preview || prefs.getString('country_code') != null ? '/' : '/setup',
      );
    } catch (_) {
      if (mounted) context.go('/setup');
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: DecoratedBox(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          colors: [Color(0xFF12382F), NovaColors.background],
          radius: 1.1,
        ),
      ),
      child: Center(
        child: TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 450),
          tween: Tween(begin: .82, end: 1),
          builder: (context, v, child) =>
              Transform.scale(scale: v, child: child),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const NovaMark(size: 90),
              const SizedBox(height: 15),
              RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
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
              const SizedBox(height: 7),
              const Text(
                'Conduce inteligente. Gana más.',
                style: TextStyle(color: NovaColors.textSecondary, fontSize: 14),
              ),
              const SizedBox(height: 65),
              const Text(
                'NOVA FORCE DEVELOPERS',
                style: TextStyle(
                  color: NovaColors.muted,
                  fontSize: 10,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final controller = PageController();
  int page = 0;
  static const slides = [
    (
      Icons.directions_car_outlined,
      'Movilidad con propósito',
      'Registra cada carrera y conoce cuánto ganas realmente por cada kilómetro.',
      NovaColors.emerald,
    ),
    (
      Icons.trending_up_outlined,
      'Tus números, siempre claros',
      'Visualiza ingresos, gastos y progreso diario en un solo lugar.',
      NovaColors.cyan,
    ),
    (
      Icons.build_outlined,
      'Cuida tu vehículo',
      'Organiza mantenimientos, combustible y vencimientos con datos propios.',
      NovaColors.purple,
    ),
    (
      Icons.flag_outlined,
      'Avanza hacia tus metas',
      'Convierte cada jornada en un paso hacia tus objetivos financieros.',
      NovaColors.emerald,
    ),
  ];
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_complete', true);
    if (mounted) context.go('/');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          children: [
            Row(
              children: [
                const NovaMark(size: 35),
                const SizedBox(width: 9),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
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
                const Spacer(),
                TextButton(
                  onPressed: finish,
                  child: const Text(
                    'Saltar',
                    style: TextStyle(color: NovaColors.textSecondary),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: slides.length,
                onPageChanged: (i) => setState(() => page = i),
                itemBuilder: (context, i) {
                  final slide = slides[i];
                  return Column(
                    children: [
                      Expanded(
                        child: NovaCard(
                          padding: EdgeInsets.zero,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(
                              NovaTheme.cardRadius,
                            ),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                CustomPaint(
                                  painter: _OnboardingArt(
                                    color: slide.$4,
                                    variant: i,
                                  ),
                                ),
                                Center(
                                  child: Container(
                                    width: 130,
                                    height: 130,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: slide.$4.withValues(alpha: .12),
                                      border: Border.all(
                                        color: slide.$4.withValues(alpha: .4),
                                      ),
                                    ),
                                    child: Icon(
                                      slide.$1,
                                      size: 66,
                                      color: slide.$4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 26),
                      Text(
                        slide.$2,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        slide.$3,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.45,
                          color: NovaColors.textSecondary,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < slides.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: i == page ? 28 : 7,
                    height: 7,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      color: i == page ? NovaColors.emerald : NovaColors.border,
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            NovaButton(
              label: page == slides.length - 1 ? 'Comenzar' : 'Continuar',
              onPressed: () {
                if (page == slides.length - 1) {
                  finish();
                } else {
                  controller.nextPage(
                    duration: const Duration(milliseconds: 260),
                    curve: Curves.easeOutCubic,
                  );
                }
              },
              icon: page == slides.length - 1
                  ? Icons.check
                  : Icons.arrow_forward,
            ),
          ],
        ),
      ),
    ),
  );
}

class _OnboardingArt extends CustomPainter {
  _OnboardingArt({required this.color, required this.variant});
  final Color color;
  final int variant;
  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < 8; i++) {
      final y = size.height * (i + 1) / 9;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        Paint()
          ..color = NovaColors.border.withValues(alpha: .35)
          ..strokeWidth = 1,
      );
    }
    final road = Path()
      ..moveTo(size.width * .08, size.height * .96)
      ..cubicTo(
        size.width * .35,
        size.height * .75,
        size.width * .52,
        size.height * .3,
        size.width * .88,
        size.height * .08,
      );
    canvas.drawPath(
      road,
      Paint()
        ..color = color.withValues(alpha: .15)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 62
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawPath(
      road,
      Paint()
        ..color = color.withValues(alpha: .5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );
    final rng = math.Random(variant + 4);
    for (var i = 0; i < 17; i++) {
      final point = Offset(
        rng.nextDouble() * size.width,
        rng.nextDouble() * size.height,
      );
      canvas.drawCircle(
        point,
        1.5 + rng.nextDouble() * 2,
        Paint()..color = color.withValues(alpha: .3),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _OnboardingArt oldDelegate) => false;
}
