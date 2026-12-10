import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/formatters.dart';
import '../../core/theme/nova_theme.dart';
import '../../core/widgets/nova_widgets.dart';
import '../../data/nova_database.dart';

class CalculatorScreen extends ConsumerStatefulWidget {
  const CalculatorScreen({super.key});
  @override
  ConsumerState<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends ConsumerState<CalculatorScreen> {
  final fare = TextEditingController();
  final pickup = TextEditingController();
  final trip = TextEditingController();
  final minutes = TextEditingController();
  final commission = TextEditingController(text: '0');
  final costKm = TextEditingController(text: '0');
  final tolls = TextEditingController(text: '0');
  final targetHour = TextEditingController(text: '25000');
  bool scanning = false;
  @override
  void initState() {
    super.initState();
    for (final c in [
      fare,
      pickup,
      trip,
      minutes,
      commission,
      costKm,
      tolls,
      targetHour,
    ]) {
      c.addListener(refresh);
    }
  }

  void refresh() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    for (final c in [
      fare,
      pickup,
      trip,
      minutes,
      commission,
      costKm,
      tolls,
      targetHour,
    ]) {
      c.removeListener(refresh);
      c.dispose();
    }
    super.dispose();
  }

  double num(TextEditingController c) =>
      double.tryParse(
        c.text.replaceAll(',', '.').replaceAll(RegExp(r'[^0-9.]'), ''),
      ) ??
      0;

  Future<void> scan() async {
    if (kIsWeb) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('El análisis de capturas está disponible en Android.'),
        ),
      );
      return;
    }
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image == null) return;
    setState(() => scanning = true);
    final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
    try {
      final result = await recognizer.processImage(
        InputImage.fromFilePath(image.path),
      );
      final values = RegExp(r'\$?\s?\d{1,3}(?:[.,]\d{3})+|\$?\s?\d{4,7}')
          .allMatches(result.text)
          .map(
            (m) =>
                int.tryParse(m.group(0)!.replaceAll(RegExp(r'[^0-9]'), '')) ??
                0,
          )
          .where((v) => v > 1000)
          .toList();
      if (values.isNotEmpty) {
        fare.text = values.reduce((a, b) => a > b ? a : b).toString();
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              values.isEmpty
                  ? 'No se detectó un valor. Escríbelo manualmente.'
                  : 'Valor detectado. Verifica los datos antes de decidir.',
            ),
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo analizar la captura.')),
        );
      }
    } finally {
      await recognizer.close();
      if (mounted) setState(() => scanning = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final entries = ref.watch(entriesProvider).value ?? <MoneyEntry>[];
    final historicalDistance = entries
        .where((e) => e.kind == 'ride')
        .fold<double>(0, (s, e) => s + e.distanceKm);
    final historicalCost = entries
        .where((e) => entryAmountMinor(e) < 0)
        .fold<double>(0, (s, e) => s - entryAmountMinor(e) / 100);
    final suggestedCost = historicalDistance > 0
        ? historicalCost / historicalDistance
        : 0;
    final km = num(pickup) + num(trip);
    final hours = num(minutes) / 60;
    final rate = (num(commission) / 100).clamp(0, .95);
    final cost = num(costKm) * km + num(tolls);
    final net = num(fare) * (1 - rate) - cost;
    final perKm = km > 0 ? net / km : 0.0;
    final perHour = hours > 0 ? net / hours : 0.0;
    final minimum = (num(targetHour) * hours + cost) / (1 - rate);
    final suggested = minimum * 1.15;
    final ratio = num(targetHour) > 0 ? perHour / num(targetHour) : 0.0;
    final statusColor = ratio >= 1
        ? NovaColors.emerald
        : ratio >= .7
        ? NovaColors.warning
        : NovaColors.expense;
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconButton(
                          onPressed: () => context.pop(),
                          icon: const Icon(
                            Icons.arrow_back,
                            color: NovaColors.text,
                          ),
                        ),
                        const Text(
                          'Calculadora de rentabilidad',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const Text(
                          'Evalúa una carrera antes de aceptarla',
                          style: TextStyle(
                            fontSize: 13,
                            color: NovaColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 16),
                        NovaOutlinedButton(
                          label: scanning
                              ? 'Analizando...'
                              : 'Analizar captura con OCR',
                          icon: Icons.document_scanner_outlined,
                          onPressed: scanning ? null : scan,
                        ),
                        const SizedBox(height: 14),
                        NovaCard(
                          child: Column(
                            children: [
                              NovaInputField(
                                label: 'Valor ofrecido',
                                controller: fare,
                                keyboardType: TextInputType.number,
                                suffix: currencyPreference.value,
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: NovaInputField(
                                      label: 'Hasta el pasajero',
                                      controller: pickup,
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                            decimal: true,
                                          ),
                                      suffix: 'km',
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: NovaInputField(
                                      label: 'Recorrido',
                                      controller: trip,
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                            decimal: true,
                                          ),
                                      suffix: 'km',
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: NovaInputField(
                                      label: 'Duración estimada',
                                      controller: minutes,
                                      keyboardType: TextInputType.number,
                                      suffix: 'min',
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: NovaInputField(
                                      label: 'Comisión',
                                      controller: commission,
                                      keyboardType: TextInputType.number,
                                      suffix: '%',
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: NovaInputField(
                                      label: 'Costo por km',
                                      controller: costKm,
                                      keyboardType: TextInputType.number,
                                      suffix: currencyPreference.value,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: NovaInputField(
                                      label: 'Peajes',
                                      controller: tolls,
                                      keyboardType: TextInputType.number,
                                      suffix: currencyPreference.value,
                                    ),
                                  ),
                                ],
                              ),
                              if (suggestedCost > 0)
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: TextButton(
                                    onPressed: () => costKm.text = suggestedCost
                                        .round()
                                        .toString(),
                                    child: Text(
                                      'Usar costo histórico: ${money(suggestedCost)}/km',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: NovaColors.emerald,
                                      ),
                                    ),
                                  ),
                                ),
                              const SizedBox(height: 10),
                              NovaInputField(
                                label: 'Objetivo por hora',
                                controller: targetHour,
                                keyboardType: TextInputType.number,
                                suffix: currencyPreference.value,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        NovaGradientCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Ganancia neta estimada',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: NovaColors.textSecondary,
                                ),
                              ),
                              NovaFinancialValue(
                                value: net.round(),
                                color: net >= 0
                                    ? NovaColors.bright
                                    : NovaColors.expense,
                              ),
                              const SizedBox(height: 13),
                              NovaStatusBadge(
                                label: ratio >= 1
                                    ? 'Rentable según tu objetivo'
                                    : ratio >= .7
                                    ? 'Por debajo del objetivo'
                                    : 'Rentabilidad baja',
                                color: statusColor,
                              ),
                              const SizedBox(height: 11),
                              NovaProgressBar(value: ratio, height: 9),
                              const SizedBox(height: 15),
                              _result(
                                'Ganancia por kilómetro',
                                money(perKm),
                                NovaColors.text,
                              ),
                              _result(
                                'Ganancia por hora',
                                money(perHour),
                                NovaColors.text,
                              ),
                              _result(
                                'Precio mínimo recomendado',
                                money(minimum),
                                NovaColors.warning,
                              ),
                              _result(
                                'Precio sugerido para negociar',
                                money(suggested),
                                NovaColors.bright,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Estimación basada en los valores ingresados; confirma tiempos, peajes y costos reales.',
                          style: TextStyle(
                            fontSize: 11,
                            color: NovaColors.textSecondary,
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

  Widget _result(String label, String value, Color color) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: NovaColors.textSecondary,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            color: color,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}
