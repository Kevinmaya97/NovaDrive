import 'package:drift/drift.dart' hide Column;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/country_config.dart';
import '../../core/formatters.dart';
import '../../core/ride_fees.dart';
import '../../core/theme/nova_theme.dart';
import '../../core/widgets/nova_widgets.dart';
import '../../data/nova_database.dart';

class PlatformsScreen extends ConsumerStatefulWidget {
  const PlatformsScreen({super.key});
  @override
  ConsumerState<PlatformsScreen> createState() => _PlatformsScreenState();
}

class _PlatformsScreenState extends ConsumerState<PlatformsScreen> {
  String modality = 'automovil';
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(databaseProvider).initializeCountry(currentCountry),
    );
  }

  @override
  Widget build(BuildContext context) {
    final configs = ref.watch(platformsProvider).value ?? <PlatformSetting>[];
    final entries = ref.watch(entriesProvider).value ?? <MoneyEntry>[];
    final settings = ref.watch(driverSettingsProvider).value;
    final shown = configs.where((c) => c.modality == modality).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Mis plataformas')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              '${currentCountry.flag} ${currentCountry.name} · ${currentCountry.currency}',
              style: const TextStyle(color: NovaColors.textSecondary),
            ),
            const SizedBox(height: 12),
            const Text(
              'Las tasas sugeridas son estimaciones. Confirma la tarifa real en cada aplicación antes de usarla.',
              style: TextStyle(color: NovaColors.textSecondary, fontSize: 12),
            ),
            const SizedBox(height: 16),
            NovaCard(
              child: Row(
                children: [
                  const Icon(
                    Icons.local_gas_station_outlined,
                    color: NovaColors.emerald,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(child: Text('Unidad de combustible')),
                  DropdownButton<String>(
                    value: settings?.fuelUnit ?? currentCountry.fuelUnit,
                    items: const [
                      DropdownMenuItem(value: 'L', child: Text('Litros')),
                      DropdownMenuItem(value: 'gal', child: Text('Galones')),
                    ],
                    onChanged: (v) {
                      if (v != null) ref.read(databaseProvider).setFuelUnit(v);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: modality,
              decoration: const InputDecoration(labelText: 'Modalidad'),
              items: rideModalities
                  .map(
                    (m) => DropdownMenuItem(
                      value: m,
                      child: Text(modalityLabel(m)),
                    ),
                  )
                  .toList(),
              onChanged: (m) => setState(() => modality = m ?? modality),
            ),
            const SizedBox(height: 18),
            for (final config in shown) ...[
              NovaCard(
                child: Row(
                  children: [
                    const NovaIconSurface(icon: Icons.directions_car_outlined),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            config.name,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            _feeLabel(config),
                            style: const TextStyle(
                              fontSize: 12,
                              color: NovaColors.textSecondary,
                            ),
                          ),
                          Text(
                            config.confirmed
                                ? 'Confirmada por el conductor'
                                : 'Estimación · confirmar',
                            style: TextStyle(
                              fontSize: 11,
                              color: config.confirmed
                                  ? NovaColors.emerald
                                  : NovaColors.warning,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: config.enabled,
                      onChanged: (v) => ref
                          .read(databaseProvider)
                          .savePlatform(
                            PlatformSettingsCompanion(
                              id: Value(config.id),
                              enabled: Value(v),
                            ),
                          ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () => _edit(context, config),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
            ],
            const SizedBox(height: 8),
            NovaOutlinedButton(
              label: 'Agregar plataforma',
              icon: Icons.add,
              onPressed: () => _edit(context, null),
            ),
            const SizedBox(height: 24),
            const NovaSectionHeader(
              title: 'Comisiones pagadas y rentabilidad',
              icon: Icons.insights_outlined,
            ),
            const SizedBox(height: 8),
            const Text(
              'Comparación basada solo en tus carreras guardadas. Las deducciones incluyen comisión, impuestos y retenciones.',
              style: TextStyle(fontSize: 11, color: NovaColors.textSecondary),
            ),
            const SizedBox(height: 10),
            for (final name
                in entries
                    .where((e) => e.kind == 'ride' && e.modality == modality)
                    .map((e) => e.platform)
                    .toSet())
              _comparisonCard(name, entries),
            if (!entries.any((e) => e.kind == 'ride' && e.modality == modality))
              const NovaCard(
                child: NovaEmptyState(
                  icon: Icons.bar_chart_outlined,
                  title: 'Sin carreras registradas',
                  message: 'Registra viajes para comparar tus plataformas.',
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _feeLabel(PlatformSetting c) => switch (c.feeType) {
    'percent' => '${c.rate.toStringAsFixed(c.rate % 1 == 0 ? 0 : 1)}% sugerido',
    'fixed' => '${moneyMinor(c.fixedMinor)} por carrera',
    _ => 'Variable por carrera',
  };

  Widget _comparisonCard(String name, List<MoneyEntry> entries) {
    final rides = entries
        .where(
          (e) =>
              e.kind == 'ride' && e.modality == modality && e.platform == name,
        )
        .toList();
    final fees =
        rides.fold<int>(0, (s, e) => s + entryCommissionMinor(e)) / 100;
    final service = rides.fold<int>(0, (s, e) => s + e.serviceFeeMinor);
    final taxes = rides.fold<int>(0, (s, e) => s + e.taxMinor);
    final withholdings = rides.fold<int>(0, (s, e) => s + e.withholdingMinor);
    final net = rides.fold<int>(0, (s, e) => s + entryNetMinor(e)) / 100;
    final km = rides.fold<double>(0, (s, e) => s + e.distanceKm);
    final minutes = rides.fold<int>(0, (s, e) => s + e.durationMinutes);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: NovaCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 7),
            Text(
              '${rides.length} carreras · Neto ${money(net)}',
              style: const TextStyle(color: NovaColors.emerald),
            ),
            Text(
              'Deducciones ${money(fees)} · Servicio ${moneyMinor(service)} · Impuestos ${moneyMinor(taxes)} · Retenciones ${moneyMinor(withholdings)}',
              style: const TextStyle(
                fontSize: 11,
                color: NovaColors.textSecondary,
              ),
            ),
            Text(
              'Por km ${km > 0 ? money(net / km) : "—"} · Por hora ${minutes > 0 ? money(net * 60 / minutes) : "—"}',
              style: const TextStyle(
                fontSize: 11,
                color: NovaColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _edit(BuildContext context, PlatformSetting? setting) =>
      NovaBottomSheet.show<void>(
        context,
        title: setting == null ? 'Agregar plataforma' : 'Editar plataforma',
        child: _PlatformForm(setting: setting, modality: modality),
      );
}

class _PlatformForm extends ConsumerStatefulWidget {
  const _PlatformForm({required this.setting, required this.modality});
  final PlatformSetting? setting;
  final String modality;
  @override
  ConsumerState<_PlatformForm> createState() => _PlatformFormState();
}

class _PlatformFormState extends ConsumerState<_PlatformForm> {
  late final name = TextEditingController(text: widget.setting?.name ?? '');
  late final rate = TextEditingController(
    text: widget.setting?.rate.toString() ?? '0',
  );
  late final fixed = TextEditingController(
    text: widget.setting == null
        ? ''
        : (widget.setting!.fixedMinor / 100).toStringAsFixed(2),
  );
  late String type = widget.setting?.feeType ?? 'variable';
  late String modality = widget.modality;
  late bool confirmed = widget.setting?.confirmed ?? false;
  final form = GlobalKey<FormState>();
  @override
  void dispose() {
    name.dispose();
    rate.dispose();
    fixed.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Form(
    key: form,
    child: Column(
      children: [
        NovaInputField(
          label: 'Nombre',
          controller: name,
          validator: (v) =>
              (v?.trim().isEmpty ?? true) ? 'Escribe un nombre' : null,
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          initialValue: modality,
          decoration: const InputDecoration(labelText: 'Modalidad'),
          items: rideModalities
              .map(
                (m) =>
                    DropdownMenuItem(value: m, child: Text(modalityLabel(m))),
              )
              .toList(),
          onChanged: (v) => setState(() => modality = v ?? modality),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          initialValue: type,
          decoration: const InputDecoration(labelText: 'Tipo de comisión'),
          items: const [
            DropdownMenuItem(value: 'percent', child: Text('Porcentaje')),
            DropdownMenuItem(value: 'fixed', child: Text('Valor fijo')),
            DropdownMenuItem(
              value: 'variable',
              child: Text('Variable por carrera'),
            ),
          ],
          onChanged: (v) => setState(() => type = v ?? type),
        ),
        const SizedBox(height: 12),
        if (type == 'percent')
          NovaInputField(
            label: 'Comisión',
            controller: rate,
            suffix: '%',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: (v) {
              final n = double.tryParse((v ?? '').replaceAll(',', '.'));
              return n == null || n < 0 || n >= 100
                  ? 'Porcentaje entre 0 y 99,99'
                  : null;
            },
          ),
        if (type == 'fixed')
          NovaInputField(
            label: 'Comisión fija',
            controller: fixed,
            suffix: currentCountry.currency,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
        SwitchListTile(
          title: const Text('Tarifa confirmada por mí'),
          value: confirmed,
          onChanged: (v) => setState(() => confirmed = v),
        ),
        const SizedBox(height: 10),
        NovaButton(
          label: 'Guardar plataforma',
          icon: Icons.check,
          onPressed: () async {
            if (!(form.currentState?.validate() ?? false)) return;
            final db = ref.read(databaseProvider);
            final same =
                await (db.select(db.platformSettings)..where(
                      (t) =>
                          t.countryCode.equals(currentCountry.code) &
                          t.name.equals(name.text.trim()) &
                          t.modality.equals(modality),
                    ))
                    .getSingleOrNull();
            if (same != null && same.id != widget.setting?.id) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Ya existe esta plataforma para la modalidad.',
                    ),
                  ),
                );
              }
              return;
            }
            await db.savePlatform(
              PlatformSettingsCompanion.insert(
                id: widget.setting == null
                    ? const Value.absent()
                    : Value(widget.setting!.id),
                countryCode: currentCountry.code,
                name: name.text.trim(),
                modality: modality,
                feeType: Value(type),
                rate: Value(
                  double.tryParse(rate.text.replaceAll(',', '.')) ?? 0,
                ),
                fixedMinor: Value(parseMoneyMinor(fixed.text)),
                confirmed: Value(confirmed),
                enabled: Value(widget.setting?.enabled ?? true),
              ),
            );
            if (context.mounted) Navigator.of(context).pop();
          },
        ),
      ],
    ),
  );
}
