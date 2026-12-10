import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatters.dart';
import '../../core/theme/nova_theme.dart';
import '../../core/widgets/nova_widgets.dart';
import '../../data/nova_database.dart';
import '../../data/shift_summary.dart';

class ShiftsScreen extends ConsumerStatefulWidget {
  const ShiftsScreen({super.key});
  @override
  ConsumerState<ShiftsScreen> createState() => _ShiftsScreenState();
}

class _ShiftsScreenState extends ConsumerState<ShiftsScreen> {
  Timer? timer;
  DateTime now = DateTime.now();
  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => now = DateTime.now());
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shifts = ref.watch(shiftsProvider).value ?? <Shift>[];
    final entries = ref.watch(entriesProvider).value ?? <MoneyEntry>[];
    final active = shifts.where((s) => s.endedAt == null).firstOrNull;
    final elapsed = active == null ? Duration.zero : _workDuration(active, now);
    final rest = active == null
        ? Duration.zero
        : Duration(
            seconds:
                active.pausedSeconds +
                (active.pausedAt == null
                    ? 0
                    : now.difference(active.pausedAt!).inSeconds),
          );
    final shiftEntries = active == null
        ? <MoneyEntry>[]
        : entriesForShift(active, entries);
    final income =
        shiftEntries
            .where((e) => entryAmountMinor(e) > 0)
            .fold<int>(0, (s, e) => s + entryAmountMinor(e)) /
        100;
    final expenses =
        shiftEntries
            .where((e) => entryAmountMinor(e) < 0)
            .fold<int>(0, (s, e) => s - entryAmountMinor(e)) /
        100;
    final commission =
        shiftEntries.fold<int>(0, (s, e) => s + entryCommissionMinor(e)) / 100;
    final net = income - expenses - commission;
    final rides = shiftEntries.where((e) => e.kind == 'ride').length;
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Jornadas',
                        style: TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Text(
                        'Tu tiempo, tus carreras y tus ganancias',
                        style: TextStyle(
                          fontSize: 13,
                          color: NovaColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 18),
                      NovaGradientCard(
                        child: Column(
                          children: [
                            NovaStatusBadge(
                              label: active == null
                                  ? 'Sin jornada activa'
                                  : active.status == 'paused'
                                  ? 'En pausa'
                                  : 'Jornada activa',
                              color: active == null
                                  ? NovaColors.textSecondary
                                  : active.status == 'paused'
                                  ? NovaColors.warning
                                  : NovaColors.emerald,
                            ),
                            const SizedBox(height: 20),
                            SizedBox(
                              width: 205,
                              height: 205,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  SizedBox.expand(
                                    child: CircularProgressIndicator(
                                      value: active == null
                                          ? 0
                                          : (elapsed.inMinutes / 480).clamp(
                                              0,
                                              1,
                                            ),
                                      strokeWidth: 8,
                                      backgroundColor: NovaColors.elevated,
                                      valueColor: const AlwaysStoppedAnimation(
                                        NovaColors.emerald,
                                      ),
                                      strokeCap: StrokeCap.round,
                                    ),
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        Icons.timer_outlined,
                                        color: NovaColors.bright,
                                        size: 26,
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        _duration(elapsed),
                                        style: const TextStyle(
                                          fontSize: 34,
                                          fontWeight: FontWeight.w800,
                                          fontFeatures: [
                                            FontFeature.tabularFigures(),
                                          ],
                                        ),
                                      ),
                                      const Text(
                                        'Tiempo trabajado',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: NovaColors.textSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                            if (active == null)
                              NovaButton(
                                label: 'Iniciar jornada',
                                icon: Icons.play_arrow_outlined,
                                onPressed: start,
                              )
                            else
                              Row(
                                children: [
                                  Expanded(
                                    child: active.status == 'paused'
                                        ? NovaButton(
                                            label: 'Reanudar',
                                            icon: Icons.play_arrow_outlined,
                                            onPressed: () => resume(active),
                                          )
                                        : NovaOutlinedButton(
                                            label: 'Pausar',
                                            icon: Icons.pause_outlined,
                                            onPressed: () => pause(active),
                                          ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: NovaOutlinedButton(
                                      label: 'Finalizar',
                                      icon: Icons.stop_outlined,
                                      onPressed: () => end(active),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      LayoutBuilder(
                        builder: (context, c) => GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: c.maxWidth >= 600 ? 3 : 2,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: c.maxWidth >= 600 ? 2.2 : 1.8,
                          children: [
                            NovaMetricCard(
                              icon: Icons.payments_outlined,
                              label: 'Ingresos',
                              value: money(income),
                            ),
                            NovaMetricCard(
                              icon: Icons.directions_car_outlined,
                              label: 'Carreras',
                              value: '$rides',
                            ),
                            NovaMetricCard(
                              icon: Icons.timer_outlined,
                              label: 'Tiempo trabajado',
                              value: _duration(elapsed),
                            ),
                            NovaMetricCard(
                              icon: Icons.free_breakfast_outlined,
                              label: 'Descanso',
                              value: _duration(rest),
                            ),
                            NovaMetricCard(
                              icon: Icons.trending_up_outlined,
                              label: 'Ganancia por hora',
                              value: elapsed.inSeconds > 0
                                  ? money(net / (elapsed.inSeconds / 3600))
                                  : money(0),
                            ),
                            NovaMetricCard(
                              icon: Icons.account_balance_wallet_outlined,
                              label: 'Ganancia neta',
                              value: money(net),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      NovaCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const NovaSectionHeader(
                              title: 'Meta diaria',
                              icon: Icons.flag_outlined,
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Text(
                                  money(net),
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: NovaColors.bright,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  money(active?.dailyGoal ?? 0),
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: NovaColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            NovaProgressBar(
                              value: (active?.dailyGoal ?? 0) > 0
                                  ? net / active!.dailyGoal
                                  : 0,
                              height: 10,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      NovaCard(
                        child: Column(
                          children: [
                            const NovaSectionHeader(
                              title: 'Historial de jornadas',
                              icon: Icons.history,
                            ),
                            const Divider(color: NovaColors.border),
                            if (shifts.where((s) => s.endedAt != null).isEmpty)
                              const NovaEmptyState(
                                icon: Icons.calendar_month_outlined,
                                title: 'Sin jornadas finalizadas',
                                message: 'Tu historial aparecerá aquí.',
                              )
                            else
                              for (final s
                                  in shifts
                                      .where((s) => s.endedAt != null)
                                      .take(12))
                                InkWell(
                                  onTap: () =>
                                      _showSummary(context, s, entries),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 9,
                                    ),
                                    child: Row(
                                      children: [
                                        const NovaIconSurface(
                                          icon: Icons.calendar_today_outlined,
                                          size: 36,
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                shortDate(s.startedAt),
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              Text(
                                                '${_duration(_workDuration(s, s.endedAt!))} · '
                                                '${entriesForShift(s, entries).where((e) => e.kind == 'ride').length} carreras',
                                                style: const TextStyle(
                                                  fontSize: 10,
                                                  color:
                                                      NovaColors.textSecondary,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Text(
                                          money(
                                            ShiftSummary.from(
                                              entriesForShift(s, entries),
                                            ).net,
                                          ),
                                          style: const TextStyle(
                                            color: NovaColors.emerald,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Duration _workDuration(Shift shift, DateTime at) {
    final end = shift.endedAt ?? at;
    final currentPause = shift.pausedAt == null
        ? 0
        : end.difference(shift.pausedAt!).inSeconds;
    return Duration(
      seconds:
          (end.difference(shift.startedAt).inSeconds -
                  shift.pausedSeconds -
                  currentPause)
              .clamp(0, 999999999),
    );
  }

  String _duration(Duration d) =>
      '${d.inHours.toString().padLeft(2, '0')}:${(d.inMinutes % 60).toString().padLeft(2, '0')}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

  void _showSummary(
    BuildContext context,
    Shift shift,
    List<MoneyEntry> entries,
  ) {
    final totals = ShiftSummary.from(entriesForShift(shift, entries));
    NovaBottomSheet.show<void>(
      context,
      title: 'Resumen · ${shortDate(shift.startedAt)}',
      child: Column(
        children: [
          _summaryRow('Ingresos', money(totals.income), NovaColors.emerald),
          _summaryRow('Gastos', money(totals.expenses), NovaColors.expense),
          _summaryRow(
            'Comisiones',
            money(totals.commission),
            NovaColors.purple,
          ),
          const Divider(color: NovaColors.border),
          _summaryRow('Ganancia neta', money(totals.net), NovaColors.bright),
          _summaryRow('Carreras', '${totals.rides}', NovaColors.text),
          _summaryRow(
            'Tiempo trabajado',
            _duration(_workDuration(shift, shift.endedAt!)),
            NovaColors.text,
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, Color color) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 9),
    child: Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(color: NovaColors.textSecondary),
          ),
        ),
        Text(
          value,
          style: TextStyle(color: color, fontWeight: FontWeight.w700),
        ),
      ],
    ),
  );
  Future<void> start() async {
    await ref.read(databaseProvider).beginShift();
  }

  Future<void> pause(Shift shift) async {
    await ref
        .read(databaseProvider)
        .updateShift(
          shift.copyWith(status: 'paused', pausedAt: Value(DateTime.now())),
        );
  }

  Future<void> resume(Shift shift) async {
    await ref
        .read(databaseProvider)
        .updateShift(
          shift.copyWith(
            status: 'active',
            pausedAt: const Value(null),
            pausedSeconds:
                shift.pausedSeconds +
                DateTime.now().difference(shift.pausedAt!).inSeconds,
          ),
        );
  }

  Future<void> end(Shift shift) async {
    await ref
        .read(databaseProvider)
        .updateShift(
          shift.copyWith(
            status: 'finished',
            endedAt: Value(DateTime.now()),
            pausedAt: const Value(null),
            pausedSeconds:
                shift.pausedSeconds +
                (shift.pausedAt == null
                    ? 0
                    : DateTime.now().difference(shift.pausedAt!).inSeconds),
          ),
        );
  }
}
