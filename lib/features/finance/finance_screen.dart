import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatters.dart';
import '../../core/theme/nova_theme.dart';
import '../../core/widgets/nova_widgets.dart';
import '../../core/widgets/record_sheet.dart';
import '../../data/nova_database.dart';
import '../dashboard/revenue_chart.dart';

class FinanceScreen extends ConsumerStatefulWidget {
  const FinanceScreen({super.key});
  @override
  ConsumerState<FinanceScreen> createState() => _FinanceScreenState();
}

class _FinanceScreenState extends ConsumerState<FinanceScreen> {
  int period = 7;
  String category = 'Todas';
  String platform = 'Todas';
  @override
  Widget build(BuildContext context) {
    final all = ref.watch(entriesProvider).value ?? <MoneyEntry>[];
    final now = DateTime.now();
    final entries = all
        .where(
          (e) => e.occurredAt.isAfter(now.subtract(Duration(days: period))),
        )
        .toList();
    final income =
        entries
            .where((e) => entryAmountMinor(e) > 0)
            .fold<int>(0, (s, e) => s + entryAmountMinor(e)) /
        100;
    final expenses =
        entries
            .where((e) => entryAmountMinor(e) < 0)
            .fold<int>(0, (s, e) => s - entryAmountMinor(e)) /
        100;
    final commissions =
        entries.fold<int>(0, (s, e) => s + entryCommissionMinor(e)) / 100;
    final categories = <String, int>{};
    for (final e in entries.where((e) => entryAmountMinor(e) < 0)) {
      categories.update(
        e.category,
        (v) => v - entryAmountMinor(e),
        ifAbsent: () => -entryAmountMinor(e),
      );
    }
    final filtered = entries
        .where(
          (e) =>
              (category == 'Todas' || e.category == category) &&
              (platform == 'Todas' || e.platform == platform),
        )
        .toList();
    final chartDays = List.generate(
      7,
      (i) => DateUtils.dateOnly(now.subtract(Duration(days: 6 - i))),
    );
    final chartValues = chartDays
        .map(
          (d) => entries
              .where((e) => DateUtils.isSameDay(e.occurredAt, d))
              .fold<double>(0, (s, e) => s + entryNetMinor(e) / 100),
        )
        .toList();
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 950),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Finanzas',
                        style: TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Text(
                        'Controla cada peso de tu actividad',
                        style: TextStyle(
                          fontSize: 13,
                          color: NovaColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          for (final days in [7, 30, 90])
                            Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(
                                  days == 7
                                      ? '7 días'
                                      : days == 30
                                      ? '30 días'
                                      : '90 días',
                                ),
                                selected: period == days,
                                onSelected: (_) =>
                                    setState(() => period = days),
                                selectedColor: NovaColors.emeraldDark,
                                backgroundColor: NovaColors.surface,
                                labelStyle: TextStyle(
                                  color: period == days
                                      ? NovaColors.bright
                                      : NovaColors.textSecondary,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      NovaGradientCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Balance financiero',
                              style: TextStyle(
                                fontSize: 15,
                                color: NovaColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 5),
                            NovaFinancialValue(
                              value: income - expenses - commissions,
                            ),
                            const SizedBox(height: 13),
                            Row(
                              children: [
                                Expanded(
                                  child: _mini(
                                    'Ingresos',
                                    money(income),
                                    NovaColors.emerald,
                                  ),
                                ),
                                Expanded(
                                  child: _mini(
                                    'Gastos',
                                    money(expenses),
                                    NovaColors.expense,
                                  ),
                                ),
                                Expanded(
                                  child: _mini(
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
                      const SizedBox(height: 14),
                      NovaChartCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const NovaSectionHeader(
                              title: 'Evolución financiera',
                              icon: Icons.show_chart,
                            ),
                            const SizedBox(height: 10),
                            RevenueChart(days: chartDays, values: chartValues),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      NovaCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const NovaSectionHeader(
                              title: 'Gastos por categoría',
                              icon: Icons.donut_large_outlined,
                            ),
                            const SizedBox(height: 14),
                            if (categories.isEmpty)
                              const NovaEmptyState(
                                icon: Icons.pie_chart_outline,
                                title: 'Sin gastos',
                                message:
                                    'Registra gastos para ver su distribución.',
                              )
                            else
                              SizedBox(
                                height: 190,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: PieChart(
                                        PieChartData(
                                          centerSpaceRadius: 43,
                                          sectionsSpace: 3,
                                          sections: categories.entries
                                              .toList()
                                              .asMap()
                                              .entries
                                              .map(
                                                (item) => PieChartSectionData(
                                                  value: item.value.value
                                                      .toDouble(),
                                                  title: '',
                                                  radius: 27,
                                                  color:
                                                      _pieColors[item.key %
                                                          _pieColors.length],
                                                ),
                                              )
                                              .toList(),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: ListView(
                                        shrinkWrap: true,
                                        children: categories.entries
                                            .toList()
                                            .asMap()
                                            .entries
                                            .map(
                                              (item) => Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 4,
                                                    ),
                                                child: Row(
                                                  children: [
                                                    CircleAvatar(
                                                      radius: 4,
                                                      backgroundColor:
                                                          _pieColors[item.key %
                                                              _pieColors
                                                                  .length],
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Expanded(
                                                      child: Text(
                                                        item.value.key,
                                                        style: const TextStyle(
                                                          fontSize: 11,
                                                        ),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ),
                                                    Text(
                                                      money(
                                                        item.value.value / 100,
                                                      ),
                                                      style: const TextStyle(
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            )
                                            .toList(),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      NovaCard(
                        child: Column(
                          children: [
                            const NovaSectionHeader(
                              title: 'Movimientos',
                              icon: Icons.receipt_long_outlined,
                            ),
                            const SizedBox(height: 9),
                            Row(
                              children: [
                                Expanded(
                                  child: _filter('Categoría', category, [
                                    'Todas',
                                    ...all.map((e) => e.category).toSet(),
                                  ], (v) => setState(() => category = v)),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: _filter('Plataforma', platform, [
                                    'Todas',
                                    ...all
                                        .where((e) => e.platform.isNotEmpty)
                                        .map((e) => e.platform)
                                        .toSet(),
                                  ], (v) => setState(() => platform = v)),
                                ),
                              ],
                            ),
                            const Divider(color: NovaColors.border),
                            if (filtered.isEmpty)
                              const NovaEmptyState(
                                icon: Icons.receipt_long_outlined,
                                title: 'Sin movimientos',
                                message: 'Tus registros aparecerán aquí.',
                              )
                            else
                              for (final e in filtered.take(30)) ...[
                                NovaTransactionTile(
                                  title: e.category,
                                  subtitle:
                                      '${e.platform.isEmpty ? e.kind : e.platform} · ${shortDate(e.occurredAt)}',
                                  amount: entryNetMinor(e) / 100,
                                  icon: e.kind == 'ride'
                                      ? Icons.directions_car_outlined
                                      : e.kind == 'fuel'
                                      ? Icons.local_gas_station_outlined
                                      : Icons.receipt_long_outlined,
                                ),
                                const Divider(
                                  height: 1,
                                  color: NovaColors.border,
                                ),
                              ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      NovaButton(
                        label: 'Registrar movimiento',
                        onPressed: () =>
                            showRecordSheet(context, RecordType.expense),
                        icon: Icons.add,
                      ),
                      const SizedBox(height: 14),
                      const NovaAdContainer(),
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

  static const _pieColors = [
    NovaColors.emerald,
    NovaColors.cyan,
    NovaColors.purple,
    NovaColors.warning,
    NovaColors.expense,
  ];
  Widget _mini(String label, String value, Color color) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(fontSize: 10, color: NovaColors.textSecondary),
      ),
      const SizedBox(height: 3),
      Text(
        value,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: color,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    ],
  );
  Widget _filter(
    String label,
    String selected,
    List<String> options,
    ValueChanged<String> change,
  ) => DropdownButtonFormField<String>(
    initialValue: selected,
    isExpanded: true,
    decoration: InputDecoration(
      labelText: label,
      contentPadding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
    ),
    items: options
        .map(
          (e) => DropdownMenuItem(
            value: e,
            child: Text(
              e,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11),
            ),
          ),
        )
        .toList(),
    onChanged: (v) {
      if (v != null) change(v);
    },
  );
}
