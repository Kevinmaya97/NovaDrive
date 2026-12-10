import 'dart:io';

import 'package:flutter/foundation.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/formatters.dart';
import '../../core/theme/nova_theme.dart';
import '../../core/widgets/nova_widgets.dart';
import '../../data/nova_database.dart';
import '../dashboard/revenue_chart.dart';

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});
  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  RewardedAd? rewarded;
  bool unlocked = false;
  bool loading = false;
  @override
  void initState() {
    super.initState();
    _readUnlock();
    _loadRewarded();
  }

  Future<void> _readUnlock() async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateUtils.dateOnly(DateTime.now()).toIso8601String();
    if (mounted) {
      setState(() => unlocked = prefs.getString('report_unlock_day') == today);
    }
  }

  void _loadRewarded() {
    if (kIsWeb || !Platform.isAndroid) return;
    setState(() => loading = true);
    RewardedAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/5224354917',
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          if (mounted) {
            setState(() {
              rewarded = ad;
              loading = false;
            });
          } else {
            ad.dispose();
          }
        },
        onAdFailedToLoad: (_) {
          if (mounted) {
            setState(() {
              rewarded = null;
              loading = false;
            });
          }
        },
      ),
    );
  }

  void _showRewarded() {
    final ad = rewarded;
    if (ad == null) return;
    rewarded = null;
    ad.fullScreenContentCallback = FullScreenContentCallback<RewardedAd>(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        if (mounted) _loadRewarded();
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        ad.dispose();
        if (mounted) _loadRewarded();
      },
    );
    ad.show(
      onUserEarnedReward: (_, _) async {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(
          'report_unlock_day',
          DateUtils.dateOnly(DateTime.now()).toIso8601String(),
        );
        if (mounted) setState(() => unlocked = true);
      },
    );
  }

  @override
  void dispose() {
    rewarded?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final entries = ref.watch(entriesProvider).value ?? <MoneyEntry>[];
    final shifts = ref.watch(shiftsProvider).value ?? <Shift>[];
    final driving = shifts.any((s) => s.endedAt == null);
    final now = DateTime.now();
    final month = entries
        .where(
          (e) =>
              e.occurredAt.year == now.year && e.occurredAt.month == now.month,
        )
        .toList();
    final gross =
        month
            .where((e) => entryAmountMinor(e) > 0)
            .fold<int>(0, (s, e) => s + entryAmountMinor(e)) /
        100;
    final costs =
        month
            .where((e) => entryAmountMinor(e) < 0)
            .fold<int>(0, (s, e) => s - entryAmountMinor(e)) /
        100;
    final commissions =
        month.fold<int>(0, (s, e) => s + entryCommissionMinor(e)) / 100;
    final net = gross - costs - commissions;
    final rides = month.where((e) => e.kind == 'ride').toList();
    final minutes = rides.fold<int>(0, (s, e) => s + e.durationMinutes);
    final distance = rides.fold<double>(0, (s, e) => s + e.distanceKm);
    final days = List.generate(
      7,
      (i) => DateUtils.dateOnly(now.subtract(Duration(days: 6 - i))),
    );
    final values = days
        .map(
          (d) => entries
              .where((e) => DateUtils.isSameDay(e.occurredAt, d))
              .fold<double>(0, (s, e) => s + entryNetMinor(e) / 100),
        )
        .toList();
    final byPlatform = <String, int>{};
    for (final e in rides) {
      byPlatform.update(
        e.platform.isEmpty ? 'Sin plataforma' : e.platform,
        (v) => v + entryNetMinor(e),
        ifAbsent: () => entryNetMinor(e),
      );
    }
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 820),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconButton(
                          onPressed: () => context.pop(),
                          icon: const Icon(Icons.arrow_back),
                        ),
                        const Text(
                          'Reportes',
                          style: TextStyle(
                            fontSize: 27,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const Text(
                          'Resumen de tu actividad real',
                          style: TextStyle(
                            fontSize: 13,
                            color: NovaColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 16),
                        NovaGradientCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Ganancia neta del mes',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: NovaColors.textSecondary,
                                ),
                              ),
                              NovaFinancialValue(value: net),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: _sum(
                                      'Ingresos',
                                      money(gross),
                                      NovaColors.emerald,
                                    ),
                                  ),
                                  Expanded(
                                    child: _sum(
                                      'Gastos',
                                      money(costs),
                                      NovaColors.expense,
                                    ),
                                  ),
                                  Expanded(
                                    child: _sum(
                                      'Comisiones',
                                      money(commissions),
                                      NovaColors.purple,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        NovaChartCard(
                          child: Column(
                            children: [
                              const NovaSectionHeader(
                                title: 'Evolución de 7 días',
                                icon: Icons.show_chart,
                              ),
                              const SizedBox(height: 12),
                              RevenueChart(days: days, values: values),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        NovaCard(
                          child: Column(
                            children: [
                              const NovaSectionHeader(
                                title: 'Ingresos por plataforma',
                                icon: Icons.layers_outlined,
                              ),
                              const Divider(color: NovaColors.border),
                              if (byPlatform.isEmpty)
                                const NovaEmptyState(
                                  icon: Icons.directions_car_outlined,
                                  title: 'Sin carreras registradas',
                                  message: 'Las plataformas aparecerán al registrar carreras.',
                                )
                              else
                                for (final item in byPlatform.entries)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 9,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            item.key,
                                            style: const TextStyle(
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          money(item.value / 100),
                                          style: const TextStyle(
                                            color: NovaColors.bright,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        NovaCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const NovaSectionHeader(
                                title: 'Análisis avanzado',
                                icon: Icons.insights_outlined,
                              ),
                              const SizedBox(height: 10),
                              if (unlocked) ...[
                                _row(
                                  'Ganancia promedio por carrera',
                                  rides.isEmpty
                                      ? 'Sin datos'
                                      : money(net / rides.length),
                                ),
                                _row(
                                  'Ganancia por hora registrada',
                                  minutes == 0
                                      ? 'Sin datos'
                                      : money(net / (minutes / 60)),
                                ),
                                _row(
                                  'Ganancia por kilómetro',
                                  distance == 0
                                      ? 'Sin datos'
                                      : money(net / distance),
                                ),
                              ] else ...[
                                const Text(
                                  'Puedes ver métricas adicionales de hoy mediante un video recompensado voluntario.',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: NovaColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                NovaOutlinedButton(
                                  label: driving
                                      ? 'Disponible al finalizar la jornada'
                                      : loading
                                      ? 'Cargando video...'
                                      : rewarded == null
                                      ? 'Video no disponible'
                                      : 'Ver video y desbloquear',
                                  icon: Icons.play_circle_outline,
                                  onPressed: driving || rewarded == null
                                      ? null
                                      : _showRewarded,
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),
                        const NovaAdContainer(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sum(String title, String value, Color color) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(fontSize: 10, color: NovaColors.textSecondary),
      ),
      Text(
        value,
        style: TextStyle(
          fontSize: 12,
          color: color,
          fontWeight: FontWeight.w700,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    ],
  );
  Widget _row(String title, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              color: NovaColors.textSecondary,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: NovaColors.bright,
          ),
        ),
      ],
    ),
  );
}
