import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/country_config.dart';
import '../../core/formatters.dart';
import '../../core/theme/nova_theme.dart';
import '../../core/widgets/nova_header.dart';
import '../../core/widgets/nova_widgets.dart';
import '../../data/nova_database.dart';

class SetupScreen extends ConsumerStatefulWidget {
  const SetupScreen({super.key});

  @override
  ConsumerState<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends ConsumerState<SetupScreen> {
  final form = GlobalKey<FormState>();
  final name = TextEditingController();
  final brand = TextEditingController();
  final model = TextEditingController();
  final year = TextEditingController();
  final odometer = TextEditingController();
  final dates = <String, DateTime>{};
  CountryConfig? selected;
  String vehicleType = 'Automóvil';
  String fuelType = 'Gasolina';
  bool saving = false;

  @override
  void dispose() {
    for (final controller in [name, brand, model, year, odometer]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> pickDate(CountryDocument document) async {
    final date = await showDatePicker(
      context: context,
      initialDate:
          dates[document.kind] ?? DateTime.now().add(const Duration(days: 365)),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      helpText: 'Vencimiento: ${document.title}',
    );
    if (date != null) setState(() => dates[document.kind] = date);
  }

  Future<void> save() async {
    if (selected == null || !(form.currentState?.validate() ?? false)) return;
    setState(() => saving = true);
    try {
      final country = selected!;
      final db = ref.read(databaseProvider);
      await db.transaction(() async {
        await db.initializeCountry(country);
        final existingVehicle = await (db.select(
          db.vehicles,
        )..limit(1)).getSingleOrNull();
        await db.saveVehicle(
          VehiclesCompanion.insert(
            id: existingVehicle == null
                ? const Value.absent()
                : Value(existingVehicle.id),
            brand: brand.text.trim(),
            model: model.text.trim(),
            year: int.parse(year.text),
            type: Value(vehicleType),
            fuelType: Value(fuelType),
            odometer: Value(int.parse(odometer.text)),
          ),
        );
        for (final document in country.documents) {
          final dueAt = dates[document.kind];
          if (dueAt == null) continue;
          final existing = (await db.select(db.maintenanceRecords).get())
              .where(
                (record) =>
                    record.kind == document.kind && record.completedAt == null,
              )
              .firstOrNull;
          if (existing == null) {
            await db.addMaintenance(
              MaintenanceRecordsCompanion.insert(
                kind: document.kind,
                title: document.title,
                description: Value(document.description),
                dueAt: Value(dueAt),
              ),
            );
          } else {
            await db
                .update(db.maintenanceRecords)
                .replace(
                  existing.copyWith(
                    title: document.title,
                    description: document.description,
                    dueAt: Value(dueAt),
                  ),
                );
          }
        }
      });
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('country_code', country.code);
      await prefs.setString('currency', country.currency);
      await prefs.setString('driver_name', name.text.trim());
      await prefs.setBool('onboarding_complete', true);
      countryPreference.value = country.code;
      currencyPreference.value = country.currency;
      driverName.value = name.text.trim();
      if (mounted) context.go('/');
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'No se pudieron guardar los datos. Inténtalo de nuevo.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
            children: [
              const Row(
                children: [
                  NovaMark(size: 42),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Configura NovaDriver',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              const Text(
                'Tus datos quedan guardados en este dispositivo. No necesitas crear una cuenta.',
                style: TextStyle(color: NovaColors.textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 24),
              const NovaSectionHeader(
                title: '1. Escoge tu país',
                icon: Icons.public,
              ),
              const SizedBox(height: 8),
              NovaCard(
                child: DropdownButtonFormField<CountryConfig>(
                  initialValue: selected,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'País donde conduces',
                  ),
                  items: countries
                      .map(
                        (country) => DropdownMenuItem(
                          value: country,
                          child: Text(
                            '${country.flag} ${country.name} · ${country.currency}',
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (country) => setState(() {
                    selected = country;
                    dates.clear();
                  }),
                ),
              ),
              if (selected != null) ...[
                const SizedBox(height: 20),
                const NovaSectionHeader(
                  title: '2. Tu perfil',
                  icon: Icons.person_outline,
                ),
                const SizedBox(height: 8),
                Form(
                  key: form,
                  child: Column(
                    children: [
                      NovaInputField(
                        label: 'Tu nombre',
                        controller: name,
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Escribe tu nombre'
                            : null,
                      ),
                      const SizedBox(height: 18),
                      const NovaSectionHeader(
                        title: '3. Tu vehículo',
                        icon: Icons.directions_car_outlined,
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        initialValue: vehicleType,
                        decoration: const InputDecoration(
                          labelText: 'Tipo de vehículo',
                        ),
                        items:
                            [
                                  'Automóvil',
                                  'Motocicleta',
                                  'Camioneta',
                                  'Taxi',
                                  'Otro',
                                ]
                                .map(
                                  (type) => DropdownMenuItem(
                                    value: type,
                                    child: Text(type),
                                  ),
                                )
                                .toList(),
                        onChanged: (type) =>
                            setState(() => vehicleType = type ?? vehicleType),
                      ),
                      const SizedBox(height: 10),
                      NovaInputField(
                        label: 'Marca',
                        controller: brand,
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Escribe la marca'
                            : null,
                      ),
                      const SizedBox(height: 10),
                      NovaInputField(
                        label: 'Modelo',
                        controller: model,
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Escribe el modelo'
                            : null,
                      ),
                      const SizedBox(height: 10),
                      NovaInputField(
                        label: 'Año',
                        controller: year,
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          final value = int.tryParse(v ?? '');
                          return value == null ||
                                  value < 1950 ||
                                  value > DateTime.now().year + 1
                              ? 'Escribe un año válido'
                              : null;
                        },
                      ),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<String>(
                        initialValue: fuelType,
                        decoration: const InputDecoration(
                          labelText: 'Combustible',
                        ),
                        items:
                            [
                                  'Gasolina',
                                  'Diésel',
                                  'Gas',
                                  'Híbrido',
                                  'Eléctrico',
                                ]
                                .map(
                                  (type) => DropdownMenuItem(
                                    value: type,
                                    child: Text(type),
                                  ),
                                )
                                .toList(),
                        onChanged: (type) =>
                            setState(() => fuelType = type ?? fuelType),
                      ),
                      const SizedBox(height: 10),
                      NovaInputField(
                        label: 'Kilometraje actual',
                        controller: odometer,
                        keyboardType: TextInputType.number,
                        suffix: 'km',
                        validator: (v) =>
                            int.tryParse(v ?? '') == null || int.parse(v!) < 0
                            ? 'Escribe un kilometraje válido'
                            : null,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const NovaSectionHeader(
                  title: '4. Documentos y revisión',
                  icon: Icons.verified_user_outlined,
                ),
                const SizedBox(height: 6),
                const Text(
                  'Añade las fechas que conozcas. Podrás completar las demás en Mi vehículo.',
                  style: TextStyle(
                    color: NovaColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                for (final document in selected!.documents)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: NovaCard(
                      onTap: () => pickDate(document),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.event_outlined,
                            color: NovaColors.emerald,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  document.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  dates[document.kind] == null
                                      ? 'Agregar vencimiento'
                                      : shortDate(dates[document.kind]!),
                                  style: const TextStyle(
                                    color: NovaColors.textSecondary,
                                    fontSize: 12,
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
                  ),
                const SizedBox(height: 14),
                NovaButton(
                  label: saving ? 'Guardando...' : 'Empezar con mis datos',
                  icon: Icons.arrow_forward,
                  onPressed: saving ? null : save,
                ),
              ],
            ],
          ),
        ),
      ),
    ),
  );
}
