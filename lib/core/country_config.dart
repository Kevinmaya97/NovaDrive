import 'package:flutter/foundation.dart';

class CountryDocument {
  const CountryDocument(this.kind, this.title, this.description);
  final String kind;
  final String title;
  final String description;
}

class RidePlatform {
  const RidePlatform(this.name, {this.suggestedCommission});
  final String name;
  final double? suggestedCommission;
}

class CountryConfig {
  const CountryConfig({
    required this.code,
    required this.name,
    required this.flag,
    required this.currency,
    required this.locale,
    required this.fuelUnit,
    required this.documents,
    required this.platforms,
  });
  final String code, name, flag, currency, locale, fuelUnit;
  final List<CountryDocument> documents;
  final List<RidePlatform> platforms;
}

// Estimaciones iniciales indicadas por el usuario. Cada conductor debe confirmarlas.
const _direct = RidePlatform('Viajes particulares', suggestedCommission: 0);
const _custom = RidePlatform('Plataforma personalizada');
const rideModalities = ['automovil', 'motocicleta', 'taxi', 'domicilios'];
String modalityLabel(String value) => switch (value) {
  'automovil' => 'Automóvil',
  'motocicleta' => 'Motocicleta',
  'taxi' => 'Taxi',
  'domicilios' => 'Domicilios',
  _ => value,
};
const countries = <CountryConfig>[
  CountryConfig(
    code: 'CO',
    name: 'Colombia',
    flag: '🇨🇴',
    currency: 'COP',
    locale: 'es_CO',
    fuelUnit: 'gal',
    documents: [
      CountryDocument('soat', 'SOAT', 'Seguro obligatorio'),
      CountryDocument(
        'inspection',
        'Revisión técnico-mecánica',
        'Certificado de revisión',
      ),
    ],
    platforms: [
      RidePlatform('inDrive', suggestedCommission: 10),
      RidePlatform('Uber', suggestedCommission: 25),
      RidePlatform('DiDi', suggestedCommission: 15),
      RidePlatform('Cabify', suggestedCommission: 20),
      RidePlatform('Yango', suggestedCommission: 15),
      _direct,
      _custom,
    ],
  ),
  CountryConfig(
    code: 'MX',
    name: 'México',
    flag: '🇲🇽',
    currency: 'MXN',
    locale: 'es_MX',
    fuelUnit: 'L',
    documents: [
      CountryDocument(
        'insurance',
        'Seguro de responsabilidad civil',
        'Póliza del vehículo',
      ),
      CountryDocument(
        'inspection',
        'Verificación vehicular',
        'Cuando aplique en tu estado',
      ),
    ],
    platforms: [
      RidePlatform('inDrive', suggestedCommission: 12),
      RidePlatform('Uber', suggestedCommission: 25),
      RidePlatform('DiDi', suggestedCommission: 20),
      RidePlatform('Cabify', suggestedCommission: 20),
      _direct,
      _custom,
    ],
  ),
  CountryConfig(
    code: 'EC',
    name: 'Ecuador',
    flag: '🇪🇨',
    currency: 'USD',
    locale: 'es_EC',
    fuelUnit: 'gal',
    documents: [
      CountryDocument(
        'registration',
        'Matrícula vehicular',
        'Fecha de renovación',
      ),
      CountryDocument(
        'inspection',
        'Revisión técnica vehicular',
        'Cuando aplique en tu cantón',
      ),
    ],
    platforms: [
      RidePlatform('inDrive', suggestedCommission: 9.5),
      RidePlatform('Uber', suggestedCommission: 25),
      RidePlatform('DiDi', suggestedCommission: 15),
      RidePlatform('Cabify', suggestedCommission: 25),
      _direct,
      _custom,
    ],
  ),
  CountryConfig(
    code: 'PE',
    name: 'Perú',
    flag: '🇵🇪',
    currency: 'PEN',
    locale: 'es_PE',
    fuelUnit: 'gal',
    documents: [
      CountryDocument(
        'soat',
        'SOAT o CAT',
        'Seguro o certificado contra accidentes',
      ),
      CountryDocument(
        'inspection',
        'Inspección técnica vehicular',
        'Certificado CITV',
      ),
    ],
    platforms: [
      RidePlatform('inDrive', suggestedCommission: 10),
      RidePlatform('Uber', suggestedCommission: 25),
      RidePlatform('DiDi', suggestedCommission: 20),
      RidePlatform('Cabify', suggestedCommission: 20),
      RidePlatform('Yango', suggestedCommission: 15),
      _direct,
      _custom,
    ],
  ),
  CountryConfig(
    code: 'AR',
    name: 'Argentina',
    flag: '🇦🇷',
    currency: 'ARS',
    locale: 'es_AR',
    fuelUnit: 'L',
    documents: [
      CountryDocument(
        'insurance',
        'Seguro obligatorio',
        'Responsabilidad civil',
      ),
      CountryDocument('inspection', 'RTO / VTV', 'Según jurisdicción'),
    ],
    platforms: [
      RidePlatform('inDrive', suggestedCommission: 10),
      RidePlatform('Uber', suggestedCommission: 25),
      RidePlatform('DiDi', suggestedCommission: 15),
      RidePlatform('Cabify', suggestedCommission: 25),
      _direct,
      _custom,
    ],
  ),
  CountryConfig(
    code: 'CL',
    name: 'Chile',
    flag: '🇨🇱',
    currency: 'CLP',
    locale: 'es_CL',
    fuelUnit: 'L',
    documents: [
      CountryDocument(
        'insurance',
        'SOAP',
        'Seguro obligatorio de accidentes personales',
      ),
      CountryDocument('inspection', 'Revisión técnica', 'Certificado vigente'),
    ],
    platforms: [
      RidePlatform('inDrive', suggestedCommission: 10),
      RidePlatform('Uber', suggestedCommission: 25),
      RidePlatform('DiDi', suggestedCommission: 15),
      RidePlatform('Cabify', suggestedCommission: 20),
      _direct,
      _custom,
    ],
  ),
  CountryConfig(
    code: 'ES',
    name: 'España',
    flag: '🇪🇸',
    currency: 'EUR',
    locale: 'es_ES',
    fuelUnit: 'L',
    documents: [
      CountryDocument('insurance', 'Seguro obligatorio', 'Póliza del vehículo'),
      CountryDocument('inspection', 'ITV', 'Inspección técnica de vehículos'),
    ],
    platforms: [
      RidePlatform('Uber', suggestedCommission: 25),
      RidePlatform('Cabify', suggestedCommission: 25),
      RidePlatform('Bolt', suggestedCommission: 20),
      RidePlatform('FREENOW', suggestedCommission: 15),
      _direct,
      _custom,
    ],
  ),
];

final countryPreference = ValueNotifier<String>('CO');
CountryConfig get currentCountry => countries.firstWhere(
  (c) => c.code == countryPreference.value,
  orElse: () => countries.first,
);
