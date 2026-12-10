import 'package:clock/clock.dart';

import 'dart:io';
import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../core/formatters.dart';
import '../../core/country_config.dart';
import '../../core/notifications/reminders.dart';
import '../../core/theme/nova_theme.dart';
import '../../core/widgets/nova_header.dart';
import '../../core/widgets/nova_widgets.dart';
import '../../core/widgets/record_sheet.dart';
import '../../data/nova_database.dart';

class VehicleScreen extends ConsumerWidget {
  const VehicleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehicle = ref.watch(vehicleProvider).value;
    final maintenance =
        ref.watch(maintenanceProvider).value ?? <MaintenanceRecord>[];
    final entries = ref.watch(entriesProvider).value ?? <MoneyEntry>[];
    final fuelUnit =
        ref.watch(driverSettingsProvider).value?.fuelUnit ??
        currentCountry.fuelUnit;
    final done = maintenance.where((m) => m.completedAt != null).toList();
    final pending = maintenance.where((m) => m.completedAt == null).toList();
    final fuel =
        entries
            .where(
              (e) =>
                  e.kind == 'fuel' && e.odometerAt != null && e.fuelLiters > 0,
            )
            .toList()
          ..sort((a, b) => a.odometerAt!.compareTo(b.odometerAt!));
    double? efficiency;
    if (fuel.length >= 2) {
      final traveled = fuel.last.odometerAt! - fuel.first.odometerAt!;
      final liters = fuel.skip(1).fold<double>(0, (s, e) => s + e.fuelLiters);
      if (traveled > 0 && liters > 0) {
        efficiency = traveled / liters * (fuelUnit == 'gal' ? 3.785411784 : 1);
      }
    }
    final expense =
        entries
            .where((e) => entryAmountMinor(e) < 0)
            .fold<int>(0, (s, e) => s - entryAmountMinor(e)) /
        100;
    final distance = entries
        .where((e) => e.kind == 'ride')
        .fold<double>(0, (s, e) => s + e.distanceKm);
    final costPerKm = distance > 0 ? expense / distance : null;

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
          stops: [0, .35, 1],
        ),
      ),
      child: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 950),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const NovaHeader(vehicle: true),
                        const SizedBox(height: 22),
                        Row(
                          children: [
                            Container(
                              width: 4,
                              height: 35,
                              decoration: BoxDecoration(
                                color: NovaColors.emerald,
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Mi vehículo',
                                    style: TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const Text(
                                    'Gestiona el mantenimiento, combustible y documentación',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: NovaColors.textSecondary,
                                    ),
                                    maxLines: 2,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        _vehicleCard(context, vehicle, pending),
                        const SizedBox(height: 12),
                        LayoutBuilder(
                          builder: (context, c) => c.maxWidth >= 320
                              ? Row(
                                  children: [
                                    Expanded(
                                      child: NovaMetricCard(
                                        icon: Icons.local_gas_station_outlined,
                                        label: 'Rendimiento promedio',
                                        compact: true,
                                        value: efficiency == null
                                            ? '0 km/$fuelUnit'
                                            : '${efficiency.toStringAsFixed(1)} km/$fuelUnit',
                                      ),
                                    ),
                                    const SizedBox(width: 9),
                                    Expanded(
                                      child: NovaMetricCard(
                                        icon: Icons.paid_outlined,
                                        label: 'Costo por kilómetro',
                                        compact: true,
                                        value: costPerKm == null
                                            ? '${money(0)} ${currencyPreference.value}'
                                            : '${money(costPerKm)} ${currencyPreference.value}',
                                      ),
                                    ),
                                  ],
                                )
                              : Column(
                                  children: [
                                    NovaMetricCard(
                                      icon: Icons.local_gas_station_outlined,
                                      label: 'Rendimiento promedio',
                                      value: efficiency == null
                                          ? '0 km/$fuelUnit'
                                          : '${efficiency.toStringAsFixed(1)} km/$fuelUnit',
                                    ),
                                    const SizedBox(height: 9),
                                    NovaMetricCard(
                                      icon: Icons.paid_outlined,
                                      label: 'Costo por kilómetro',
                                      value: costPerKm == null
                                          ? '${money(0)} ${currencyPreference.value}'
                                          : '${money(costPerKm)} ${currencyPreference.value}',
                                    ),
                                  ],
                                ),
                        ),
                        const SizedBox(height: 17),
                        NovaSectionHeader(
                          title: 'Próximos mantenimientos y vencimientos',
                          icon: Icons.calendar_month_outlined,
                          action: 'Agregar',
                          onAction: () => showMaintenancePlan(context),
                        ),
                        const SizedBox(height: 5),
                        _maintenanceCard(context, vehicle, pending),
                        const SizedBox(height: 16),
                        NovaSectionHeader(
                          title: 'Historial de mantenimientos',
                          icon: Icons.build_outlined,
                          action: 'Ver historial',
                          onAction: () => _showHistory(context, done),
                        ),
                        const SizedBox(height: 5),
                        _historyCard(done),
                        const SizedBox(height: 16),
                        LayoutBuilder(
                          builder: (context, c) => c.maxWidth >= 540
                              ? Row(
                                  children: [
                                    Expanded(
                                      child: NovaButton(
                                        label: 'Registrar mantenimiento',
                                        icon: Icons.build_outlined,
                                        onPressed: () => showRecordSheet(
                                          context,
                                          RecordType.maintenance,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: NovaOutlinedButton(
                                        label: 'Registrar combustible',
                                        icon: Icons.local_gas_station_outlined,
                                        onPressed: () => showRecordSheet(
                                          context,
                                          RecordType.fuel,
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              : Column(
                                  children: [
                                    NovaButton(
                                      label: 'Registrar mantenimiento',
                                      icon: Icons.build_outlined,
                                      onPressed: () => showRecordSheet(
                                        context,
                                        RecordType.maintenance,
                                      ),
                                    ),
                                    const SizedBox(height: 9),
                                    NovaOutlinedButton(
                                      label: 'Registrar combustible',
                                      icon: Icons.local_gas_station_outlined,
                                      onPressed: () => showRecordSheet(
                                        context,
                                        RecordType.fuel,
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
      ),
    );
  }

  Widget _vehicleCard(
    BuildContext context,
    Vehicle? vehicle,
    List<MaintenanceRecord> pending,
  ) {
    if (vehicle == null) {
      return NovaVehicleCard(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: NovaEmptyState(
            icon: Icons.directions_car_outlined,
            title: 'Agrega tu vehículo',
            message: 'Registra sus datos para organizar combustible, mantenimiento y documentos.',
            action: NovaButton(
              label: 'Agregar vehículo',
              onPressed: () => showVehicleEditor(context, null),
              icon: Icons.add,
            ),
          ),
        ),
      );
    }
    final soon = pending
        .where((m) => _status(m, vehicle.odometer) == _DueStatus.soon)
        .length;
    final expired = pending
        .where((m) => _status(m, vehicle.odometer) == _DueStatus.expired)
        .length;
    final score = pending.isEmpty
        ? null
        : (1 - soon * .08 - expired * .25).clamp(0.0, 1.0);
    return NovaVehicleCard(
      child: Column(
        children: [
          SizedBox(
            height: 150,
            child: Row(
              children: [
                Expanded(
                  flex: 9,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(21),
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFF07362F), Color(0xFF0B1F2B)],
                            ),
                          ),
                        ),
                        Positioned(
                          right: 10,
                          top: -32,
                          child: Transform.rotate(
                            angle: .45,
                            child: Container(
                              width: 30,
                              height: 190,
                              color: NovaColors.emerald.withValues(alpha: .32),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 48,
                          top: -32,
                          child: Transform.rotate(
                            angle: .45,
                            child: Container(
                              width: 16,
                              height: 190,
                              color: NovaColors.emerald.withValues(alpha: .15),
                            ),
                          ),
                        ),
                        if (vehicle.imagePath != null &&
                            (kIsWeb
                                ? vehicle.imagePath!.startsWith('data:image/')
                                : File(vehicle.imagePath!).existsSync()))
                          kIsWeb
                              ? Image.memory(
                                  base64Decode(
                                    vehicle.imagePath!.split(',').last,
                                  ),
                                  fit: BoxFit.cover,
                                )
                              : Image.file(
                                  File(vehicle.imagePath!),
                                  fit: BoxFit.cover,
                                )
                        else
                          Positioned(
                            left: -12,
                            right: -12,
                            bottom: 7,
                            height: 95,
                            child: Image.asset(
                              'assets/images/vehicle_default.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 11,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(11, 12, 12, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () => showVehicleEditor(context, vehicle),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  '${vehicle.brand} ${vehicle.model}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const Icon(
                                Icons.chevron_right,
                                color: NovaColors.textSecondary,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${vehicle.year} · ${vehicle.type} · ${vehicle.fuelType}',
                          style: const TextStyle(
                            fontSize: 10,
                            color: NovaColors.textSecondary,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Divider(color: NovaColors.border),
                        const Text(
                          'Kilometraje actual',
                          style: TextStyle(
                            fontSize: 10,
                            color: NovaColors.textSecondary,
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${integer(vehicle.odometer)} km',
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            IconButton(
                              onPressed: () =>
                                  showVehicleEditor(context, vehicle),
                              icon: const Icon(
                                Icons.edit_outlined,
                                color: NovaColors.textSecondary,
                                size: 19,
                              ),
                              tooltip: 'Editar kilometraje',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: NovaColors.border),
          Padding(
            padding: const EdgeInsets.all(9),
            child: Row(
              children: [
                const NovaIconSurface(
                  icon: Icons.monitor_heart_outlined,
                  size: 32,
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Estado de mantenimiento',
                        style: TextStyle(
                          fontSize: 10,
                          color: NovaColors.textSecondary,
                        ),
                      ),
                      Text(
                        score == null
                            ? 'Sin configurar'
                            : score >= .8
                            ? 'Al día'
                            : 'Revisar pendientes',
                        style: const TextStyle(
                          color: NovaColors.bright,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 90,
                  child: NovaProgressBar(value: score ?? 0, height: 8),
                ),
                const SizedBox(width: 8),
                Text(
                  score == null ? '—' : '${(score * 100).round()}%',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _maintenanceCard(
    BuildContext context,
    Vehicle? vehicle,
    List<MaintenanceRecord> pending,
  ) {
    final suggestions = <(String, String, IconData)>[
      ('oil', 'Cambio de aceite', Icons.oil_barrel_outlined),
      ('tires', 'Llantas', Icons.tire_repair_outlined),
      ('brakes', 'Frenos', Icons.car_repair_outlined),
      for (final document in currentCountry.documents)
        (
          document.kind,
          document.title,
          document.kind == 'inspection'
              ? Icons.assignment_turned_in_outlined
              : Icons.shield_outlined,
        ),
    ];
    final rows = <(String, String, IconData, MaintenanceRecord?)>[];
    for (final s in suggestions) {
      final match = pending.where((m) => m.kind == s.$1).firstOrNull;
      rows.add((s.$1, s.$2, s.$3, match));
    }
    for (final m in pending.where(
      (m) => !suggestions.any((s) => s.$1 == m.kind),
    )) {
      rows.add((m.kind, m.title, Icons.build_outlined, m));
    }
    return NovaCard(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 3),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            InkWell(
              onTap: () => showMaintenancePlan(
                context,
                kind: rows[i].$1,
                title: rows[i].$2,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 7),
                child: Row(
                  children: [
                    NovaIconSurface(icon: rows[i].$3, size: 37),
                    const SizedBox(width: 9),
                    Expanded(
                      flex: 6,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            rows[i].$2,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            rows[i].$4?.description.isNotEmpty == true
                                ? rows[i].$4!.description
                                : 'Toca para configurar',
                            style: const TextStyle(
                              fontSize: 10,
                              color: NovaColors.textSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Text(
                        _dueLabel(rows[i].$4, vehicle?.odometer),
                        style: const TextStyle(
                          fontSize: 10,
                          color: NovaColors.textSecondary,
                        ),
                        maxLines: 2,
                        textAlign: TextAlign.right,
                      ),
                    ),
                    const SizedBox(width: 7),
                    if (rows[i].$4 != null)
                      NovaStatusBadge(
                        label: _statusLabel(
                          _status(rows[i].$4!, vehicle?.odometer),
                        ),
                        color: _statusColor(
                          _status(rows[i].$4!, vehicle?.odometer),
                        ),
                      )
                    else
                      const Icon(
                        Icons.add_circle_outline,
                        size: 18,
                        color: NovaColors.emerald,
                      ),
                  ],
                ),
              ),
            ),
            if (i != rows.length - 1)
              const Divider(height: 1, color: NovaColors.border),
          ],
        ],
      ),
    );
  }

  Widget _historyCard(List<MaintenanceRecord> done) => NovaCard(
    padding: const EdgeInsets.fromLTRB(14, 7, 14, 7),
    child: done.isEmpty
        ? const NovaEmptyState(
            icon: Icons.history,
            title: 'Sin mantenimientos registrados',
            message: 'Los trabajos realizados aparecerán aquí.',
          )
        : Column(
            children: [
              for (var i = 0; i < done.take(3).length; i++)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 19,
                      child: Column(
                        children: [
                          Container(
                            width: 9,
                            height: 9,
                            margin: const EdgeInsets.only(top: 15),
                            decoration: const BoxDecoration(
                              color: NovaColors.bright,
                              shape: BoxShape.circle,
                            ),
                          ),
                          if (i < done.take(3).length - 1)
                            Container(
                              width: 2,
                              height: 42,
                              color: NovaColors.emeraldDark,
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 7),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              done[i].title,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '${shortDate(done[i].completedAt!)}${done[i].odometer == null ? '' : ' · ${integer(done[i].odometer!)} km'}',
                              style: const TextStyle(
                                fontSize: 10,
                                color: NovaColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (done[i].cost != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 11),
                        child: Text(
                          money(done[i].cost!),
                          style: const TextStyle(
                            fontSize: 11,
                            color: NovaColors.bright,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                  ],
                ),
            ],
          ),
  );

  void _showHistory(BuildContext context, List<MaintenanceRecord> done) =>
      NovaBottomSheet.show<void>(
        context,
        title: 'Historial de mantenimientos',
        child: _historyCard(done),
      );
}

enum _DueStatus { current, soon, expired, unknown }

_DueStatus _status(MaintenanceRecord m, int? odometer) {
  if (m.dueAt != null) {
    final days = m.dueAt!.difference(clock.now()).inDays;
    return days < 0
        ? _DueStatus.expired
        : days <= 30
        ? _DueStatus.soon
        : _DueStatus.current;
  }
  if (m.dueOdometer != null && odometer != null) {
    final km = m.dueOdometer! - odometer;
    return km < 0
        ? _DueStatus.expired
        : km <= 1500
        ? _DueStatus.soon
        : _DueStatus.current;
  }
  return _DueStatus.unknown;
}

String _statusLabel(_DueStatus status) => switch (status) {
  _DueStatus.current => 'Vigente',
  _DueStatus.soon => 'Próximo',
  _DueStatus.expired => 'Vencido',
  _DueStatus.unknown => 'Pendiente',
};
Color _statusColor(_DueStatus status) => switch (status) {
  _DueStatus.current => NovaColors.emerald,
  _DueStatus.soon => NovaColors.warning,
  _DueStatus.expired => NovaColors.expense,
  _DueStatus.unknown => NovaColors.textSecondary,
};
String _dueLabel(MaintenanceRecord? m, int? odometer) {
  if (m == null) return 'Sin fecha';
  if (m.dueAt != null) return 'Vence: ${shortDate(m.dueAt!)}';
  if (m.dueOdometer != null) {
    return odometer == null
        ? '${integer(m.dueOdometer!)} km'
        : 'En ${integer(m.dueOdometer! - odometer)} km';
  }
  return 'Sin fecha';
}

void showVehicleEditor(BuildContext context, Vehicle? vehicle) =>
    NovaBottomSheet.show<void>(
      context,
      title: vehicle == null ? 'Agregar vehículo' : 'Editar vehículo',
      child: _VehicleForm(vehicle: vehicle),
    );

class _VehicleForm extends ConsumerStatefulWidget {
  const _VehicleForm({this.vehicle});
  final Vehicle? vehicle;
  @override
  ConsumerState<_VehicleForm> createState() => _VehicleFormState();
}

class _VehicleFormState extends ConsumerState<_VehicleForm> {
  late final brand = TextEditingController(text: widget.vehicle?.brand ?? '');
  late final model = TextEditingController(text: widget.vehicle?.model ?? '');
  late final year = TextEditingController(
    text: widget.vehicle?.year.toString() ?? '',
  );
  late final odometer = TextEditingController(
    text: widget.vehicle?.odometer.toString() ?? '',
  );
  String? imagePath;
  String type = 'Automóvil';
  String fuel = 'Gasolina';
  @override
  void initState() {
    super.initState();
    imagePath = widget.vehicle?.imagePath;
    type = widget.vehicle?.type ?? 'Automóvil';
    fuel = widget.vehicle?.fuelType ?? 'Gasolina';
  }

  @override
  void dispose() {
    for (final c in [brand, model, year, odometer]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> pickPhoto() async {
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 84,
      maxWidth: 1400,
    );
    if (picked == null) return;
    if (kIsWeb) {
      final bytes = await picked.readAsBytes();
      setState(
        () => imagePath = 'data:image/jpeg;base64,${base64Encode(bytes)}',
      );
      return;
    }
    final dir = await getApplicationDocumentsDirectory();
    final destination = p.join(
      dir.path,
      'vehicle_${clock.now().millisecondsSinceEpoch}${p.extension(picked.path)}',
    );
    await File(picked.path).copy(destination);
    setState(() => imagePath = destination);
  }

  Future<void> save() async {
    final parsedYear = int.tryParse(year.text);
    final parsedOdometer = int.tryParse(odometer.text);
    if (brand.text.trim().isEmpty ||
        model.text.trim().isEmpty ||
        parsedYear == null ||
        parsedOdometer == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Completa marca, modelo, año y kilometraje.'),
        ),
      );
      return;
    }
    await ref
        .read(databaseProvider)
        .saveVehicle(
          VehiclesCompanion.insert(
            id: widget.vehicle == null
                ? const Value.absent()
                : Value(widget.vehicle!.id),
            brand: brand.text.trim(),
            model: model.text.trim(),
            year: parsedYear,
            type: Value(type),
            fuelType: Value(fuel),
            odometer: Value(parsedOdometer),
            imagePath: Value(imagePath),
          ),
        );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      InkWell(
        onTap: pickPhoto,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 85,
          width: double.infinity,
          decoration: BoxDecoration(
            color: NovaColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: NovaColors.border),
          ),
          child: imagePath == null
              ? const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_a_photo_outlined, color: NovaColors.emerald),
                    Text(
                      'Agregar fotografía',
                      style: TextStyle(
                        fontSize: 12,
                        color: NovaColors.textSecondary,
                      ),
                    ),
                  ],
                )
              : kIsWeb
              ? Image.memory(
                  base64Decode(imagePath!.split(',').last),
                  fit: BoxFit.cover,
                )
              : Image.file(File(imagePath!), fit: BoxFit.cover),
        ),
      ),
      const SizedBox(height: 12),
      NovaInputField(label: 'Marca', controller: brand),
      const SizedBox(height: 10),
      NovaInputField(label: 'Modelo', controller: model),
      const SizedBox(height: 10),
      NovaInputField(
        label: 'Año',
        controller: year,
        keyboardType: TextInputType.number,
      ),
      const SizedBox(height: 10),
      NovaInputField(
        label: 'Kilometraje actual',
        controller: odometer,
        keyboardType: TextInputType.number,
        suffix: 'km',
      ),
      const SizedBox(height: 10),
      Row(
        children: [
          Expanded(
            child: DropdownButtonFormField<String>(
              initialValue: type,
              decoration: const InputDecoration(labelText: 'Tipo'),
              items: [
                'Automóvil',
                'Moto',
                'Camioneta',
                'Otro',
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() => type = v ?? type),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: DropdownButtonFormField<String>(
              initialValue: fuel,
              decoration: const InputDecoration(labelText: 'Combustible'),
              items: [
                'Gasolina',
                'Diésel',
                'Gas',
                'Eléctrico',
                'Híbrido',
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() => fuel = v ?? fuel),
            ),
          ),
        ],
      ),
      const SizedBox(height: 18),
      NovaButton(label: 'Guardar vehículo', onPressed: save, icon: Icons.check),
    ],
  );
}

void showMaintenancePlan(BuildContext context, {String? kind, String? title}) =>
    NovaBottomSheet.show<void>(
      context,
      title: 'Programar mantenimiento',
      child: _PlanForm(kind: kind, title: title),
    );

class _PlanForm extends ConsumerStatefulWidget {
  const _PlanForm({this.kind, this.title});
  final String? kind;
  final String? title;
  @override
  ConsumerState<_PlanForm> createState() => _PlanFormState();
}

class _PlanFormState extends ConsumerState<_PlanForm> {
  late final title = TextEditingController(text: widget.title ?? '');
  final description = TextEditingController();
  final dueKm = TextEditingController();
  DateTime? dueAt;
  @override
  void dispose() {
    title.dispose();
    description.dispose();
    dueKm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      NovaInputField(label: 'Nombre', controller: title),
      const SizedBox(height: 10),
      NovaInputField(label: 'Descripción', controller: description),
      const SizedBox(height: 10),
      NovaInputField(
        label: 'Kilometraje de vencimiento (opcional)',
        controller: dueKm,
        keyboardType: TextInputType.number,
        suffix: 'km',
      ),
      const SizedBox(height: 10),
      NovaOutlinedButton(
        label: dueAt == null
            ? 'Elegir fecha de vencimiento'
            : shortDate(dueAt!),
        icon: Icons.calendar_month_outlined,
        onPressed: () async {
          final selected = await showDatePicker(
            context: context,
            initialDate: dueAt ?? clock.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2100),
          );
          if (selected != null) setState(() => dueAt = selected);
        },
      ),
      const SizedBox(height: 14),
      NovaButton(
        label: 'Guardar recordatorio',
        onPressed: () async {
          if (title.text.trim().isEmpty) return;
          await ref
              .read(databaseProvider)
              .addMaintenance(
                MaintenanceRecordsCompanion.insert(
                  kind: widget.kind ?? 'other',
                  title: title.text.trim(),
                  description: Value(description.text.trim()),
                  dueAt: Value(dueAt),
                  dueOdometer: Value(int.tryParse(dueKm.text)),
                ),
              );
          await NovaReminders.instance.schedule(ref.read(databaseProvider));
          if (context.mounted) Navigator.of(context).pop();
        },
        icon: Icons.check,
      ),
    ],
  );
}
