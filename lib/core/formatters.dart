import 'package:intl/intl.dart';

import 'package:flutter/foundation.dart';

import 'country_config.dart';

final currencyPreference = ValueNotifier<String>('COP');
final driverName = ValueNotifier<String>('');
String money(num value, {bool signed = false}) {
  final currency = currencyPreference.value;
  final symbol = switch (currency) {
    'USD' => 'US\$',
    'PEN' => 'S/ ',
    'EUR' => '€',
    _ => '\$',
  };
  final result = currency == 'COP'
      ? '\$${NumberFormat.decimalPattern('es_CO').format(value.abs().round())}'
      : NumberFormat.currency(
          locale: currentCountry.locale,
          symbol: symbol,
          decimalDigits: currency == 'ARS' || currency == 'CLP' ? 0 : 2,
        ).format(value.abs());
  if (!signed) return value < 0 ? '-$result' : result;
  return value < 0 ? '-$result' : '+$result';
}

String moneyMinor(int minor) {
  final value = minor / 100;
  final currency = currencyPreference.value;
  final symbol = switch (currency) {
    'USD' => 'US\$',
    'PEN' => 'S/ ',
    'EUR' => '€',
    _ => '\$',
  };
  final result = NumberFormat.currency(
    locale: currentCountry.locale,
    symbol: symbol,
    decimalDigits: 2,
  ).format(value.abs());
  return minor < 0 ? '-$result' : result;
}

double fuelToLiters(double value, String unit) =>
    unit == 'gal' ? value * 3.785411784 : value;
double litersToFuel(double value, String unit) =>
    unit == 'gal' ? value / 3.785411784 : value;

String integer(num value) =>
    NumberFormat.decimalPattern(currentCountry.locale).format(value);
String shortDate(DateTime value) =>
    DateFormat('d MMM yyyy', 'es_CO').format(value);
String dayLabel(DateTime value) => DateFormat('EEE', 'es_CO').format(value);
