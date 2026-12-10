import 'package:clock/clock.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/formatters.dart';
import '../../core/theme/nova_theme.dart';
import '../../core/widgets/nova_header.dart';
import '../../core/widgets/nova_widgets.dart';
import '../../core/widgets/record_sheet.dart';
import '../../data/nova_database.dart';
import 'revenue_chart.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});
  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  bool hidden = false;
  String chartMode = 'Ingresos';

  @override
  Widget build(BuildContext context) {
    final entries = ref.watch(entriesProvider).value ?? <MoneyEntry>[];
    final shifts = ref.watch(shiftsProvider).value ?? <Shift>[];
    final maintenance =
        ref.watch(maintenanceProvider).value ?? <MaintenanceRecord>[];
    final now = clock.now();
    final activeShift = shifts.where((s) => s.endedAt == null).firstOrNull;
    final today = entries
        .where(
          (e) => activeShift == null
              ? DateUtils.isSameDay(e.occurredAt, now)
              : !e.occurredAt.isBefore(activeShift.startedAt),
        )
        .toList();
    final yesterday = entries
        .where(
          (e) => DateUtils.isSameDay(
            e.occurredAt,
            now.subtract(const Duration(days: 1)),
          ),
        )
        .toList();
    final gross =
        today
            .where((e) => entryAmountMinor(e) > 0)
            .fold<int>(0, (s, e) => s + entryAmountMinor(e)) /
        100;
    final expenses =
        today
            .where((e) => entryAmountMinor(e) < 0)
            .fold<int>(0, (s, e) => s - entryAmountMinor(e)) /
        100;
    final commissions =
        today.fold<int>(0, (s, e) => s + entryCommissionMinor(e)) / 100;
    final net = gross - expenses - commissions;
    final previous =
        yesterday.fold<int>(0, (s, e) => s + entryNetMinor(e)) / 100;
    final delta = previous > 0 ? (net - previous) / previous * 100 : null;
    final rides = today.where((e) => e.kind == 'ride').toList();
    final distance = rides.fold<double>(0, (s, e) => s + e.distanceKm);
    final minutes = rides.fold<int>(0, (s, e) => s + e.durationMinutes);
    final goal =
        activeShift?.dailyGoal ??
        shifts
            .where((s) => DateUtils.isSameDay(s.startedAt, now))
            .firstOrNull
            ?.dailyGoal ??
        0;
    final completed = maintenance.where((m) => m.completedAt != null).toList();
    final due = maintenance.where((m) => m.completedAt == null).toList();

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF091C29),
            NovaColors.background,
            NovaColors.background,
          ],
          stops: [0, .34, 1],
        ),
      ),
      child: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1120),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      NovaTheme.pagePadding,
                      18,
                      NovaTheme.pagePadding,
                      36,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const NovaHeader(),
                        const SizedBox(height: 22),
                        ValueListenableBuilder<String>(
                          valueListenable: driverName,
                          builder: (context, name, _) => Text(
                            name.isEmpty ? '¡Hola!' : '¡Hola, $name!',
                            style: Theme.of(context).textTheme.headlineMedium
                                ?.copyWith(
                                  fontSize: 25,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.calendar_month_outlined,
                              size: 17,
                              color: NovaColors.textSecondary,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Hoy, ${DateFormat('EEE d MMMM yyyy', 'es_CO').format(now)}',
                              style: const TextStyle(
                                fontSize: 13,
                                color: NovaColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        _earningsCard(
                          context,
                          gross,
                          expenses,
                          commissions,
                          net,
                          previous,
                          delta,
                          goal,
                        ),
                        const SizedBox(height: 12),
                        _performanceCard(rides.length, distance, minutes, net),
                        const SizedBox(height: 12),
                        _chartCard(entries, now),
                        const SizedBox(height: 12),
                        _quickActions(context),
                        const SizedBox(height: 12),
                        LayoutBuilder(
                          builder: (context, c) {
                            if (c.maxWidth >= 700) {
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(child: _recentCard(entries)),
                                  const SizedBox(width: 12),
                                  Expanded(child: _alertsCard(due, completed)),
                                ],
                              );
                            }
                            return Column(
                              children: [
                                _recentCard(entries),
                                const SizedBox(height: 12),
                                _alertsCard(due, completed),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 24),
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

  Widget _earningsCard(
    BuildContext context,
    num gross,
    num expenses,
    num commissions,
    num net,
    num previous,
    double? delta,
    int goal,
  ) => NovaGradientCard(
    child: LayoutBuilder(
      builder: (context, c) {
        final sideBySide = c.maxWidth >= 310;
        final main = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Ganancia neta del día',
                    style: TextStyle(
                      fontSize: sideBySide ? 13 : 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => setState(() => hidden = !hidden),
                  icon: Icon(
                    hidden
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    size: 19,
                    color: NovaColors.textSecondary,
                  ),
                  tooltip: hidden ? 'Mostrar valores' : 'Ocultar valores',
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            NovaFinancialValue(
              value: net,
              hidden: hidden,
              size: sideBySide ? 29 : 36,
            ),
            const SizedBox(height: 4),
            if (delta != null)
              Row(
                children: [
                  NovaStatusBadge(
                    label:
                        '${delta >= 0 ? '↑ +' : '↓ '}${delta.toStringAsFixed(1)}%',
                    color: delta >= 0 ? NovaColors.emerald : NovaColors.expense,
                  ),
                  const SizedBox(width: 6),
                  const Flexible(
                    child: Text(
                      'vs. jornada anterior',
                      style: TextStyle(
                        fontSize: 10,
                        color: NovaColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              )
            else
              const Text(
                'Sin jornada anterior',
                style: TextStyle(fontSize: 11, color: NovaColors.textSecondary),
              ),
          ],
        );
        final breakdown = Column(
          children: [
            _breakdown(
              Icons.paid_outlined,
              'Ingresos brutos',
              gross,
              NovaColors.emerald,
            ),
            _breakdown(
              Icons.arrow_downward_rounded,
              'Gastos',
              expenses,
              NovaColors.expense,
            ),
            _breakdown(
              Icons.percent_rounded,
              'Comisiones',
              commissions,
              NovaColors.purple,
              last: true,
            ),
          ],
        );
        return Column(
          children: [
            if (sideBySide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 10, child: main),
                  Container(
                    width: 1,
                    height: 99,
                    margin: const EdgeInsets.symmetric(horizontal: 11),
                    color: NovaColors.border,
                  ),
                  Expanded(flex: 11, child: breakdown),
                ],
              )
            else ...[
              main,
              const SizedBox(height: 12),
              breakdown,
            ],
            const SizedBox(height: 15),
            const Divider(height: 1, color: NovaColors.border),
            const SizedBox(height: 10),
            Row(
              children: [
                const Text(
                  'Meta diaria:',
                  style: TextStyle(
                    fontSize: 13,
                    color: NovaColors.textSecondary,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  money(goal),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(
                  '${goal > 0 ? (net / goal * 100).clamp(0, 999).round() : 0}%',
                  style: const TextStyle(
                    color: NovaColors.bright,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 7),
            NovaProgressBar(value: goal > 0 ? net / goal : 0, height: 11),
          ],
        );
      },
    ),
  );

  Widget _breakdown(
    IconData icon,
    String label,
    num value,
    Color color, {
    bool last = false,
  }) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Column(
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 10,
                  color: NovaColors.textSecondary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text(
              hidden ? '••••' : money(value),
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        if (!last) const Divider(height: 8, color: NovaColors.border),
      ],
    ),
  );

  Widget _performanceCard(int rides, double distance, int minutes, num net) {
    final metrics = [
      (Icons.directions_car_outlined, '$rides', 'Carreras\nrealizadas'),
      (
        Icons.route_outlined,
        '${distance.toStringAsFixed(1)} km',
        'Kilómetros\nrecorridos',
      ),
      (
        Icons.schedule_outlined,
        '${minutes ~/ 60} h ${minutes % 60} min',
        'Horas\ntrabajadas',
      ),
      (
        Icons.bar_chart_outlined,
        minutes > 0 ? money(net / (minutes / 60)) : money(0),
        'Ganancia\npor hora',
      ),
      (
        Icons.signpost_outlined,
        distance > 0 ? money(net / distance) : money(0),
        'Ganancia\npor kilómetro',
      ),
    ];
    return NovaCard(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 14),
      child: LayoutBuilder(
        builder: (context, c) => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            width: c.maxWidth < 300 ? 300 : c.maxWidth,
            child: Row(
              children: [
                for (var i = 0; i < metrics.length; i++) ...[
                  if (i > 0)
                    Container(width: 1, height: 54, color: NovaColors.border),
                  Expanded(
                    child: Column(
                      children: [
                        Icon(
                          metrics[i].$1,
                          color: NovaColors.emerald,
                          size: c.maxWidth < 480 ? 19 : 23,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          metrics[i].$2,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: c.maxWidth < 480 ? 10 : 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          metrics[i].$3,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: c.maxWidth < 480 ? 8.5 : 10,
                            height: 1.15,
                            color: NovaColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _chartCard(List<MoneyEntry> entries, DateTime now) {
    final days = List.generate(
      7,
      (i) => DateUtils.dateOnly(now.subtract(Duration(days: 6 - i))),
    );
    final values = days.map((d) {
      final day = entries.where((e) => DateUtils.isSameDay(e.occurredAt, d));
      return day.fold<double>(
        0,
        (s, e) =>
            s +
            switch (chartMode) {
              'Gastos' =>
                entryAmountMinor(e) < 0 ? -entryAmountMinor(e) / 100 : 0,
              'Ganancias' => entryNetMinor(e) / 100,
              _ => entryAmountMinor(e) > 0 ? entryAmountMinor(e) / 100 : 0,
            },
      );
    }).toList();
    return NovaChartCard(
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.bar_chart_rounded,
                color: NovaColors.emerald,
                size: 22,
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Ingresos de los últimos 7 días',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
              ),
              PopupMenuButton<String>(
                initialValue: chartMode,
                onSelected: (v) => setState(() => chartMode = v),
                color: NovaColors.elevated,
                itemBuilder: (_) => [
                  'Ingresos',
                  'Gastos',
                  'Ganancias',
                ].map((v) => PopupMenuItem(value: v, child: Text(v))).toList(),
                child: NovaStatusBadge(
                  label: '$chartMode  ⌄',
                  color: NovaColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          RevenueChart(days: days, values: values),
        ],
      ),
    );
  }

  Widget _quickActions(BuildContext context) {
    final actions = [
      (
        Icons.directions_car_outlined,
        'Registrar\ncarrera',
        NovaColors.emerald,
        () => showRecordSheet(context, RecordType.ride),
      ),
      (
        Icons.receipt_long_outlined,
        'Registrar\ngasto',
        NovaColors.cyan,
        () => showRecordSheet(context, RecordType.expense),
      ),
      (
        Icons.local_gas_station_outlined,
        'Registrar\ncombustible',
        NovaColors.purple,
        () => showRecordSheet(context, RecordType.fuel),
      ),
      (
        Icons.play_arrow_outlined,
        'Iniciar\njornada',
        NovaColors.emerald,
        () => context.go('/shifts'),
      ),
      (
        Icons.calculate_outlined,
        'Calcular\nrentabilidad',
        NovaColors.cyan,
        () => context.push('/calculator'),
      ),
    ];
    return LayoutBuilder(
      builder: (context, c) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: c.maxWidth < 565 ? 565 : c.maxWidth,
          child: Row(
            children: [
              for (var i = 0; i < actions.length; i++)
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: i == 4 ? 0 : 7),
                    child: NovaCard(
                      onTap: actions[i].$4,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 12,
                      ),
                      child: Column(
                        children: [
                          NovaIconSurface(
                            icon: actions[i].$1,
                            color: actions[i].$3,
                            size: 40,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            actions[i].$2,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _recentCard(List<MoneyEntry> entries) => NovaCard(
    child: Column(
      children: [
        NovaSectionHeader(
          title: 'Actividad reciente',
          icon: Icons.history,
          action: 'Ver todo',
          onAction: () => context.go('/finance'),
        ),
        const Divider(color: NovaColors.border),
        if (entries.isEmpty)
          const NovaEmptyState(
            icon: Icons.receipt_long_outlined,
            title: 'Aún no hay movimientos',
            message: 'Tus carreras y gastos aparecerán aquí.',
          ),
        for (final e in entries.take(3)) ...[
          NovaTransactionTile(
            title:
                '${e.category}${e.platform.isNotEmpty ? ' · ${e.platform}' : ''}',
            subtitle: shortDate(e.occurredAt),
            amount: entryNetMinor(e) / 100,
            icon: e.kind == 'ride'
                ? Icons.directions_car_outlined
                : e.kind == 'fuel'
                ? Icons.local_gas_station_outlined
                : Icons.receipt_long_outlined,
          ),
          if (e != entries.take(3).last)
            const Divider(height: 1, color: NovaColors.border),
        ],
      ],
    ),
  );

  Widget _alertsCard(
    List<MaintenanceRecord> due,
    List<MaintenanceRecord> completed,
  ) => NovaCard(
    child: Column(
      children: [
        NovaSectionHeader(
          title: 'Alertas del vehículo',
          icon: Icons.build_outlined,
          action: 'Ver todo',
          onAction: () => context.go('/vehicle'),
        ),
        const Divider(color: NovaColors.border),
        if (due.isEmpty)
          const NovaEmptyState(
            icon: Icons.shield_outlined,
            title: 'Sin alertas configuradas',
            message: 'Agrega vencimientos y mantenimientos en Mi vehículo.',
          ),
        for (final m in due.take(3)) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                NovaIconSurface(
                  icon: m.kind == 'document'
                      ? Icons.shield_outlined
                      : Icons.build_outlined,
                  color: NovaColors.warning,
                  size: 37,
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        m.title,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        m.dueAt != null
                            ? 'Vence ${shortDate(m.dueAt!)}'
                            : m.dueOdometer != null
                            ? 'A los ${integer(m.dueOdometer!)} km'
                            : 'Pendiente',
                        style: const TextStyle(
                          fontSize: 10,
                          color: NovaColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                NovaStatusBadge(
                  label: m.dueAt != null && m.dueAt!.isBefore(clock.now())
                      ? 'Vencido'
                      : 'Próximo',
                  color: m.dueAt != null && m.dueAt!.isBefore(clock.now())
                      ? NovaColors.expense
                      : NovaColors.warning,
                ),
              ],
            ),
          ),
          if (m != due.take(3).last)
            const Divider(height: 1, color: NovaColors.border),
        ],
      ],
    ),
  );
}
