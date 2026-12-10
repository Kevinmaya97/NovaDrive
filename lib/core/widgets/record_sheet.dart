import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/nova_database.dart';
import '../country_config.dart';
import '../formatters.dart';
import '../ride_fees.dart';
import '../theme/nova_theme.dart';
import 'nova_widgets.dart';

enum RecordType { ride, expense, fuel, maintenance }

void showRecordSheet(BuildContext context, RecordType type) =>
    NovaBottomSheet.show<void>(
      context,
      title: switch (type) {
        RecordType.ride => 'Registrar carrera',
        RecordType.expense => 'Registrar gasto',
        RecordType.fuel => 'Registrar combustible',
        RecordType.maintenance => 'Registrar mantenimiento',
      },
      child: RecordForm(type: type),
    );

class RecordForm extends ConsumerStatefulWidget {
  const RecordForm({super.key, required this.type});
  final RecordType type;
  @override
  ConsumerState<RecordForm> createState() => _RecordFormState();
}

class _RecordFormState extends ConsumerState<RecordForm> {
  final form = GlobalKey<FormState>();
  final amount = TextEditingController();
  final category = TextEditingController();
  final rate = TextEditingController();
  final service = TextEditingController();
  final tax = TextEditingController();
  final withholding = TextEditingController();
  final distance = TextEditingController();
  final minutes = TextEditingController();
  final fuelQuantity = TextEditingController();
  final odometer = TextEditingController();
  PlatformSetting? platform;
  String modality = 'automovil';
  String feeType = 'percent';
  bool enteredReceived = false;
  bool confirmed = false;
  bool editRate = false;
  bool saving = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final db = ref.read(databaseProvider);
      await db.initializeCountry(currentCountry);
      final vehicle = await db.watchVehicle().first;
      if (!mounted || vehicle == null) return;
      setState(
        () => modality = switch (vehicle.type) {
          'Motocicleta' => 'motocicleta',
          'Taxi' => 'taxi',
          _ => 'automovil',
        },
      );
    });
  }

  @override
  void dispose() {
    for (final c in [
      amount,
      category,
      rate,
      service,
      tax,
      withholding,
      distance,
      minutes,
      fuelQuantity,
      odometer,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  int whole(TextEditingController c) =>
      int.tryParse(c.text.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
  double decimal(TextEditingController c) =>
      double.tryParse(c.text.replaceAll(',', '.')) ?? 0;

  RideFeeBreakdown get fees => calculateRideFees(
    enteredMinor: parseMoneyMinor(amount.text),
    enteredReceived: enteredReceived,
    feeType: feeType,
    rate: decimal(rate),
    fixedServiceMinor: parseMoneyMinor(service.text),
    taxMinor: parseMoneyMinor(tax.text),
    withholdingMinor: parseMoneyMinor(withholding.text),
  );

  void selectPlatform(PlatformSetting? value) {
    if (value == null) return;
    setState(() {
      platform = value;
      feeType = value.feeType;
      rate.text = value.rate.toStringAsFixed(value.rate % 1 == 0 ? 0 : 1);
      service.text = value.fixedMinor == 0
          ? ''
          : (value.fixedMinor / 100).toStringAsFixed(2);
      editRate = false;
      confirmed = value.confirmed;
    });
  }

  Future<void> save() async {
    if (!(form.currentState?.validate() ?? false)) return;
    if (widget.type == RecordType.ride && !confirmed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Confirma los cobros de esta carrera antes de guardarla.',
          ),
        ),
      );
      return;
    }
    setState(() => saving = true);
    try {
      final db = ref.read(databaseProvider);
      if (widget.type == RecordType.maintenance) {
        await db.addMaintenance(
          MaintenanceRecordsCompanion.insert(
            kind: 'other',
            title: category.text.trim(),
            completedAt: Value(DateTime.now()),
            cost: Value((parseMoneyMinor(amount.text) / 100).round()),
            odometer: Value(whole(odometer) == 0 ? null : whole(odometer)),
          ),
        );
        if (parseMoneyMinor(amount.text) > 0) {
          await db.addEntry(
            MoneyEntriesCompanion.insert(
              kind: 'expense',
              category: 'Mantenimiento',
              amount: -(parseMoneyMinor(amount.text) / 100).round(),
              amountMinor: Value(-parseMoneyMinor(amount.text)),
            ),
          );
        }
      } else {
        final ride = widget.type == RecordType.ride;
        final fuel = widget.type == RecordType.fuel;
        final fee = ride ? fees : null;
        final unit =
            ref.read(driverSettingsProvider).value?.fuelUnit ??
            currentCountry.fuelUnit;
        await db.addEntry(
          MoneyEntriesCompanion.insert(
            kind: ride
                ? 'ride'
                : fuel
                ? 'fuel'
                : 'expense',
            category: ride
                ? 'Carrera'
                : fuel
                ? 'Combustible'
                : category.text.trim(),
            platform: Value(ride ? platform!.name : ''),
            modality: Value(ride ? modality : ''),
            amount: ride
                ? fee!.grossUnits
                : -(parseMoneyMinor(amount.text) / 100).round(),
            amountMinor: Value(
              ride ? fee!.grossMinor : -parseMoneyMinor(amount.text),
            ),
            commission: Value(ride ? fee!.totalChargesUnits : 0),
            grossMinor: Value(ride ? fee!.grossMinor : 0),
            serviceFeeMinor: Value(ride ? fee!.serviceMinor : 0),
            taxMinor: Value(ride ? fee!.taxMinor : 0),
            withholdingMinor: Value(ride ? fee!.withholdingMinor : 0),
            commissionBasis: Value(
              ride && enteredReceived ? 'received' : 'gross',
            ),
            distanceKm: Value(decimal(distance)),
            durationMinutes: Value(whole(minutes)),
            fuelLiters: Value(
              fuel ? fuelToLiters(decimal(fuelQuantity), unit) : 0,
            ),
            odometerAt: Value(whole(odometer) == 0 ? null : whole(odometer)),
          ),
        );
      }
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No se pudo guardar. Inténtalo de nuevo.'),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ride = widget.type == RecordType.ride;
    final fuel = widget.type == RecordType.fuel;
    final maintenance = widget.type == RecordType.maintenance;
    final available =
        (ref.watch(platformsProvider).value ?? <PlatformSetting>[])
            .where((p) => p.enabled && p.modality == modality)
            .toList();
    final unit =
        ref.watch(driverSettingsProvider).value?.fuelUnit ??
        currentCountry.fuelUnit;
    return Form(
      key: form,
      child: Column(
        children: [
          if (!ride && !fuel) ...[
            NovaInputField(
              label: maintenance
                  ? 'Mantenimiento realizado'
                  : 'Categoría del gasto',
              controller: category,
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'Escribe una descripción'
                  : null,
            ),
            const SizedBox(height: 12),
          ],
          if (ride) ...[
            DropdownButtonFormField<bool>(
              initialValue: enteredReceived,
              decoration: const InputDecoration(
                labelText: 'Valor que ingresarás',
              ),
              items: const [
                DropdownMenuItem(
                  value: false,
                  child: Text('Valor bruto del viaje'),
                ),
                DropdownMenuItem(
                  value: true,
                  child: Text('Valor recibido tras descuentos'),
                ),
              ],
              onChanged: (v) => setState(() => enteredReceived = v ?? false),
            ),
            const SizedBox(height: 12),
          ],
          NovaInputField(
            label: ride
                ? (enteredReceived ? 'Valor recibido' : 'Ingreso bruto')
                : 'Costo',
            controller: amount,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            suffix: currentCountry.currency,
            onChanged: ride ? (_) => setState(() {}) : null,
            validator: (v) => parseMoneyMinor(v ?? '') <= 0
                ? 'Ingresa un valor mayor a cero'
                : null,
          ),
          const SizedBox(height: 12),
          if (ride) ...[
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
              onChanged: (m) => setState(() {
                modality = m ?? modality;
                platform = null;
                confirmed = false;
              }),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<PlatformSetting>(
              key: ValueKey(modality),
              initialValue: platform,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Plataforma'),
              items: available
                  .map((p) => DropdownMenuItem(value: p, child: Text(p.name)))
                  .toList(),
              onChanged: selectPlatform,
              validator: (v) => v == null ? 'Escoge una plataforma' : null,
            ),
            const SizedBox(height: 4),
            Text(
              platform?.confirmed == true
                  ? 'Tarifa confirmada por el conductor'
                  : 'Tarifa estimada: comprueba el cobro real de tu ciudad y modalidad.',
              style: TextStyle(
                fontSize: 11,
                color: platform?.confirmed == true
                    ? NovaColors.emerald
                    : NovaColors.warning,
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              key: ValueKey('${platform?.id}:$feeType'),
              initialValue: feeType,
              decoration: const InputDecoration(
                labelText: 'Tipo de cobro en esta carrera',
              ),
              items: const [
                DropdownMenuItem(value: 'percent', child: Text('Porcentaje')),
                DropdownMenuItem(value: 'fixed', child: Text('Valor fijo')),
                DropdownMenuItem(
                  value: 'variable',
                  child: Text('Variable (importe real)'),
                ),
              ],
              onChanged: platform == null
                  ? null
                  : (v) => setState(() {
                      feeType = v ?? feeType;
                      editRate = true;
                      confirmed = false;
                    }),
            ),
            const SizedBox(height: 12),
            if (feeType == 'percent')
              Row(
                children: [
                  Expanded(
                    child: NovaInputField(
                      label: 'Comisión de la plataforma',
                      controller: rate,
                      suffix: '%',
                      enabled: editRate,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      onChanged: (_) => setState(() => confirmed = false),
                      validator: (v) {
                        final n = double.tryParse(
                          (v ?? '').replaceAll(',', '.'),
                        );
                        return n == null || n < 0 || n >= 100
                            ? 'Porcentaje entre 0 y 99,99'
                            : null;
                      },
                    ),
                  ),
                  TextButton.icon(
                    onPressed: platform == null
                        ? null
                        : () => setState(() {
                            editRate = true;
                            confirmed = false;
                          }),
                    icon: const Icon(Icons.edit_outlined, size: 17),
                    label: const Text('Editar'),
                  ),
                ],
              )
            else
              NovaInputField(
                label: 'Pago por servicio',
                controller: service,
                suffix: currentCountry.currency,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (_) => setState(() => confirmed = false),
                validator: (v) => (v?.trim().isEmpty ?? true)
                    ? 'Ingresa el cobro real, incluso si es 0'
                    : null,
              ),
            const SizedBox(height: 12),
            NovaInputField(
              label: 'Impuestos cobrados',
              controller: tax,
              suffix: currentCountry.currency,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (_) => setState(() => confirmed = false),
            ),
            const SizedBox(height: 12),
            NovaInputField(
              label: 'Retenciones',
              controller: withholding,
              suffix: currentCountry.currency,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (_) => setState(() => confirmed = false),
            ),
            if (platform != null && parseMoneyMinor(amount.text) > 0) ...[
              const SizedBox(height: 8),
              Text(
                'Neto estimado: ${moneyMinor(fees.receivedMinor)}',
                style: const TextStyle(color: NovaColors.emerald),
              ),
            ],
            Material(
              type: MaterialType.transparency,
              child: CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Confirmé los cobros de esta carrera',
                  style: TextStyle(fontSize: 13),
                ),
                value: confirmed,
                onChanged: platform == null
                    ? null
                    : (v) => setState(() => confirmed = v ?? false),
              ),
            ),
            NovaInputField(
              label: 'Distancia',
              controller: distance,
              suffix: 'km',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),
            const SizedBox(height: 12),
            NovaInputField(
              label: 'Duración',
              controller: minutes,
              suffix: 'min',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
          ],
          if (fuel) ...[
            NovaInputField(
              label: 'Combustible cargado',
              controller: fuelQuantity,
              suffix: unit,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),
            const SizedBox(height: 12),
          ],
          if (fuel || maintenance) ...[
            NovaInputField(
              label: 'Kilometraje actual',
              controller: odometer,
              suffix: 'km',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
          ],
          NovaButton(
            label: saving ? 'Guardando...' : 'Guardar registro',
            onPressed: saving ? null : save,
            icon: Icons.check,
          ),
          const SizedBox(height: 8),
          const Text(
            'Los datos se guardan solo en este dispositivo.',
            style: TextStyle(fontSize: 11, color: NovaColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
