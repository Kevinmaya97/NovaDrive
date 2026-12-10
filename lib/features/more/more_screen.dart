import 'package:drift/drift.dart' show Value;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/formatters.dart';
import '../../core/country_config.dart';
import '../../core/notifications/reminders.dart';
import '../../core/ads/nova_ads.dart';
import '../../core/theme/nova_theme.dart';
import '../../core/widgets/nova_widgets.dart';
import '../../data/nova_database.dart';

class MoreScreen extends ConsumerWidget {
  const MoreScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = ref.watch(goalsProvider).value ?? <Goal>[];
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
                        'Más',
                        style: TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Text(
                        'Tus objetivos y herramientas',
                        style: TextStyle(
                          fontSize: 13,
                          color: NovaColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 17),
                      NovaCard(
                        onTap: () => context.push('/calculator'),
                        child: const Row(
                          children: [
                            NovaIconSurface(
                              icon: Icons.calculate_outlined,
                              color: NovaColors.cyan,
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Calculadora de rentabilidad',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    'Analiza carreras y capturas',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: NovaColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.chevron_right,
                              color: NovaColors.textSecondary,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      NovaCard(
                        onTap: () async {
                          await NovaAds.instance.showOnReportTransition(
                            ref.read(databaseProvider),
                          );
                          if (context.mounted) context.push('/reports');
                        },
                        child: const Row(
                          children: [
                            NovaIconSurface(
                              icon: Icons.insights_outlined,
                              color: NovaColors.purple,
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Reportes y estadísticas',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    'Analiza tus datos reales',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: NovaColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.chevron_right,
                              color: NovaColors.textSecondary,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      const NovaSectionHeader(
                        title: 'Preferencias',
                        icon: Icons.tune_outlined,
                      ),
                      const SizedBox(height: 7),
                      NovaCard(
                        onTap: () => context.push('/platforms'),
                        child: const Row(
                          children: [
                            NovaIconSurface(icon: Icons.apps_outlined),
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Mis plataformas',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Icon(
                              Icons.chevron_right,
                              color: NovaColors.textSecondary,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 9),
                      NovaCard(
                        onTap: () => showNameSheet(context),
                        child: Row(
                          children: [
                            const NovaIconSurface(icon: Icons.person_outline),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Nombre del conductor',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: NovaColors.textSecondary,
                                    ),
                                  ),
                                  Text(
                                    driverName.value.isEmpty
                                        ? 'Agregar nombre'
                                        : driverName.value,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right,
                              color: NovaColors.textSecondary,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 9),
                      NovaCard(
                        child: Row(
                          children: [
                            const NovaIconSurface(
                              icon: Icons.currency_exchange_outlined,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'País y moneda',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: NovaColors.textSecondary,
                                    ),
                                  ),
                                  Text(
                                    '${currentCountry.name} · ${currencyPreference.value}',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.lock_outline,
                              color: NovaColors.textSecondary,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 9),
                      NovaCard(
                        onTap: () async {
                          final granted = await NovaReminders.instance.enable(
                            ref.read(databaseProvider),
                          );
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  granted
                                      ? 'Recordatorios activados.'
                                      : 'No se activaron los recordatorios.',
                                ),
                              ),
                            );
                          }
                        },
                        child: const Row(
                          children: [
                            NovaIconSurface(
                              icon: Icons.notifications_active_outlined,
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Activar recordatorios',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Icon(
                              Icons.chevron_right,
                              color: NovaColors.textSecondary,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      NovaSectionHeader(
                        title: 'Metas financieras',
                        icon: Icons.flag_outlined,
                        action: 'Agregar',
                        onAction: () => showGoalSheet(context),
                      ),
                      const SizedBox(height: 7),
                      if (goals.isEmpty)
                        NovaCard(
                          child: NovaEmptyState(
                            icon: Icons.savings_outlined,
                            title: 'Aún no tienes metas',
                            message: 'Crea una meta para ahorrar, pagar deudas o cuidar tu vehículo.',
                            action: NovaButton(
                              label: 'Crear meta',
                              onPressed: () => showGoalSheet(context),
                              icon: Icons.add,
                            ),
                          ),
                        ),
                      for (final goal in goals) ...[
                        NovaCard(
                          onTap: () => showContributionSheet(context, goal),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  NovaIconSurface(icon: _goalIcon(goal.title)),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      goal.title,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  const Icon(
                                    Icons.add_circle_outline,
                                    color: NovaColors.emerald,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 13),
                              Row(
                                children: [
                                  Text(
                                    money(goal.saved),
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                      color: NovaColors.bright,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    'de ${money(goal.target)}',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: NovaColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              NovaProgressBar(
                                value: goal.target > 0
                                    ? goal.saved / goal.target
                                    : 0,
                                height: 9,
                              ),
                              const SizedBox(height: 7),
                              Row(
                                children: [
                                  Text(
                                    '${goal.target > 0 ? (goal.saved / goal.target * 100).round() : 0}% alcanzado',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: NovaColors.textSecondary,
                                    ),
                                  ),
                                  const Spacer(),
                                  if (goal.dueAt != null)
                                    Text(
                                      'Aporte sugerido: ${money(_recommended(goal))}/mes',
                                      style: const TextStyle(
                                        fontSize: 10,
                                        color: NovaColors.emerald,
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                      const SizedBox(height: 16),
                      const NovaSectionHeader(
                        title: 'Acerca de NovaDriver',
                        icon: Icons.info_outline,
                      ),
                      const SizedBox(height: 7),
                      const NovaCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Conduce inteligente. Gana más.',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Nova Force Developers',
                              style: TextStyle(
                                fontSize: 12,
                                color: NovaColors.textSecondary,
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

  IconData _goalIcon(String title) {
    final t = title.toLowerCase();
    if (t.contains('vehículo')) return Icons.directions_car_outlined;
    if (t.contains('deuda')) return Icons.credit_card_outlined;
    if (t.contains('mantenimiento')) return Icons.build_outlined;
    if (t.contains('emergencia')) return Icons.health_and_safety_outlined;
    return Icons.savings_outlined;
  }

  int _recommended(Goal goal) {
    if (goal.dueAt == null) return 0;
    final months = (goal.dueAt!.difference(DateTime.now()).inDays / 30)
        .ceil()
        .clamp(1, 1000);
    return ((goal.target - goal.saved).clamp(0, goal.target) / months).ceil();
  }
}

void showNameSheet(BuildContext context) =>
    NovaBottomSheet.show<void>(context, title: 'Tu nombre', child: _NameForm());

class _NameForm extends StatefulWidget {
  @override
  State<_NameForm> createState() => _NameFormState();
}

class _NameFormState extends State<_NameForm> {
  late final controller = TextEditingController(text: driverName.value);
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      NovaInputField(label: 'Nombre', controller: controller),
      const SizedBox(height: 14),
      NovaButton(
        label: 'Guardar nombre',
        icon: Icons.check,
        onPressed: () async {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('driver_name', controller.text.trim());
          driverName.value = controller.text.trim();
          if (context.mounted) Navigator.of(context).pop();
        },
      ),
    ],
  );
}

void showCurrencySheet(BuildContext context) => NovaBottomSheet.show<void>(
  context,
  title: 'Seleccionar moneda',
  child: Column(
    children: [
      for (final currency in ['COP', 'USD', 'EUR'])
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: NovaCard(
            onTap: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.setString('currency', currency);
              currencyPreference.value = currency;
              if (context.mounted) {
                Navigator.of(context).pop();
                context.go('/');
              }
            },
            child: Row(
              children: [
                const NovaIconSurface(icon: Icons.payments_outlined),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    currency,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                if (currencyPreference.value == currency)
                  const Icon(Icons.check, color: NovaColors.emerald),
              ],
            ),
          ),
        ),
    ],
  ),
);

void showGoalSheet(BuildContext context) => NovaBottomSheet.show<void>(
  context,
  title: 'Nueva meta financiera',
  child: const _GoalForm(),
);

class _GoalForm extends ConsumerStatefulWidget {
  const _GoalForm();
  @override
  ConsumerState<_GoalForm> createState() => _GoalFormState();
}

class _GoalFormState extends ConsumerState<_GoalForm> {
  final title = TextEditingController();
  final target = TextEditingController();
  DateTime? due;
  @override
  void dispose() {
    title.dispose();
    target.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      NovaInputField(label: 'Nombre de la meta', controller: title),
      const SizedBox(height: 10),
      Wrap(
        spacing: 6,
        children:
            [
                  'Ahorros',
                  'Pago de deudas',
                  'Fondo de mantenimiento',
                  'Fondo de emergencias',
                  'Compra de vehículo',
                ]
                .map(
                  (s) => ActionChip(
                    label: Text(s, style: const TextStyle(fontSize: 10)),
                    onPressed: () => title.text = s,
                    backgroundColor: NovaColors.surface,
                  ),
                )
                .toList(),
      ),
      const SizedBox(height: 10),
      NovaInputField(
        label: 'Valor objetivo',
        controller: target,
        keyboardType: TextInputType.number,
        suffix: currencyPreference.value,
      ),
      const SizedBox(height: 10),
      NovaOutlinedButton(
        label: due == null ? 'Fecha objetivo (opcional)' : shortDate(due!),
        icon: Icons.calendar_month_outlined,
        onPressed: () async {
          final d = await showDatePicker(
            context: context,
            initialDate: DateTime.now().add(const Duration(days: 180)),
            firstDate: DateTime.now(),
            lastDate: DateTime(2100),
          );
          if (d != null) setState(() => due = d);
        },
      ),
      const SizedBox(height: 15),
      NovaButton(
        label: 'Crear meta',
        icon: Icons.check,
        onPressed: () async {
          final amount = int.tryParse(target.text);
          if (title.text.trim().isEmpty || amount == null || amount <= 0) {
            return;
          }
          await ref
              .read(databaseProvider)
              .addGoal(
                GoalsCompanion.insert(
                  title: title.text.trim(),
                  target: amount,
                  dueAt: Value(due),
                ),
              );
          if (context.mounted) Navigator.of(context).pop();
        },
      ),
    ],
  );
}

void showContributionSheet(BuildContext context, Goal goal) =>
    NovaBottomSheet.show<void>(
      context,
      title: 'Aportar a ${goal.title}',
      child: _ContributionForm(goal: goal),
    );

class _ContributionForm extends ConsumerStatefulWidget {
  const _ContributionForm({required this.goal});
  final Goal goal;
  @override
  ConsumerState<_ContributionForm> createState() => _ContributionFormState();
}

class _ContributionFormState extends ConsumerState<_ContributionForm> {
  final amount = TextEditingController();
  @override
  void dispose() {
    amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      NovaInputField(
        label: 'Aporte',
        controller: amount,
        keyboardType: TextInputType.number,
        suffix: currencyPreference.value,
      ),
      const SizedBox(height: 15),
      NovaButton(
        label: 'Guardar aporte',
        icon: Icons.check,
        onPressed: () async {
          final value = int.tryParse(amount.text);
          if (value == null || value <= 0) return;
          await ref
              .read(databaseProvider)
              .updateGoal(
                widget.goal.copyWith(saved: widget.goal.saved + value),
              );
          if (context.mounted) Navigator.of(context).pop();
        },
      ),
    ],
  );
}
