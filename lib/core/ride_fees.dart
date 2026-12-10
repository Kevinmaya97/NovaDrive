class RideFeeBreakdown {
  const RideFeeBreakdown({
    required this.grossMinor,
    required this.serviceMinor,
    required this.taxMinor,
    required this.withholdingMinor,
  });
  final int grossMinor, serviceMinor, taxMinor, withholdingMinor;
  int get receivedMinor =>
      grossMinor - serviceMinor - taxMinor - withholdingMinor;
  int get totalChargesMinor => serviceMinor + taxMinor + withholdingMinor;
  int get grossUnits => (grossMinor / 100).round();
  int get totalChargesUnits => (totalChargesMinor / 100).round();
}

// Guarda centavos incluso en COP/CLP: la factura de la plataforma puede
// presentar fracciones aunque el panel resuma importes enteros.
int parseMoneyMinor(String input) {
  var value = input.trim().replaceAll(RegExp(r'[^\d,.]'), '');
  if (value.isEmpty) return 0;
  final lastComma = value.lastIndexOf(',');
  final lastDot = value.lastIndexOf('.');
  final separator = lastComma > lastDot ? ',' : '.';
  final index = value.lastIndexOf(separator);
  final fraction = index >= 0 ? value.substring(index + 1) : '';
  final hasDecimals = fraction.length == 1 || fraction.length == 2;
  final integerPart = (hasDecimals ? value.substring(0, index) : value)
      .replaceAll(RegExp(r'[^\d]'), '');
  final whole = int.tryParse(integerPart) ?? 0;
  if (!hasDecimals) return whole * 100;
  return whole * 100 + (int.tryParse(fraction.padRight(2, '0')) ?? 0);
}

RideFeeBreakdown calculateRideFees({
  required int enteredMinor,
  required bool enteredReceived,
  required String feeType,
  required double rate,
  required int fixedServiceMinor,
  required int taxMinor,
  required int withholdingMinor,
}) {
  final extra = taxMinor + withholdingMinor;
  int gross;
  if (!enteredReceived) {
    gross = enteredMinor;
  } else if (feeType == 'percent' && rate < 100) {
    gross = ((enteredMinor + extra) / (1 - rate / 100)).round();
  } else {
    gross = enteredMinor + fixedServiceMinor + extra;
  }
  final service = feeType == 'percent'
      ? (gross * rate / 100).round()
      : fixedServiceMinor;
  return RideFeeBreakdown(
    grossMinor: gross,
    serviceMinor: service,
    taxMinor: taxMinor,
    withholdingMinor: withholdingMinor,
  );
}
