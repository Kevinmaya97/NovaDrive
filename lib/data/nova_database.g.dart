// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nova_database.dart';

// ignore_for_file: type=lint
class $MoneyEntriesTable extends MoneyEntries
    with TableInfo<$MoneyEntriesTable, MoneyEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MoneyEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _platformMeta = const VerificationMeta(
    'platform',
  );
  @override
  late final GeneratedColumn<String> platform = GeneratedColumn<String>(
    'platform',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _commissionMeta = const VerificationMeta(
    'commission',
  );
  @override
  late final GeneratedColumn<int> commission = GeneratedColumn<int>(
    'commission',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _serviceFeeMinorMeta = const VerificationMeta(
    'serviceFeeMinor',
  );
  @override
  late final GeneratedColumn<int> serviceFeeMinor = GeneratedColumn<int>(
    'service_fee_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _grossMinorMeta = const VerificationMeta(
    'grossMinor',
  );
  @override
  late final GeneratedColumn<int> grossMinor = GeneratedColumn<int>(
    'gross_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _taxMinorMeta = const VerificationMeta(
    'taxMinor',
  );
  @override
  late final GeneratedColumn<int> taxMinor = GeneratedColumn<int>(
    'tax_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _withholdingMinorMeta = const VerificationMeta(
    'withholdingMinor',
  );
  @override
  late final GeneratedColumn<int> withholdingMinor = GeneratedColumn<int>(
    'withholding_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _modalityMeta = const VerificationMeta(
    'modality',
  );
  @override
  late final GeneratedColumn<String> modality = GeneratedColumn<String>(
    'modality',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('automovil'),
  );
  static const VerificationMeta _commissionBasisMeta = const VerificationMeta(
    'commissionBasis',
  );
  @override
  late final GeneratedColumn<String> commissionBasis = GeneratedColumn<String>(
    'commission_basis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('gross'),
  );
  static const VerificationMeta _distanceKmMeta = const VerificationMeta(
    'distanceKm',
  );
  @override
  late final GeneratedColumn<double> distanceKm = GeneratedColumn<double>(
    'distance_km',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _fuelLitersMeta = const VerificationMeta(
    'fuelLiters',
  );
  @override
  late final GeneratedColumn<double> fuelLiters = GeneratedColumn<double>(
    'fuel_liters',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _odometerAtMeta = const VerificationMeta(
    'odometerAt',
  );
  @override
  late final GeneratedColumn<int> odometerAt = GeneratedColumn<int>(
    'odometer_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationMinutesMeta = const VerificationMeta(
    'durationMinutes',
  );
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
    'duration_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    category,
    platform,
    amount,
    amountMinor,
    commission,
    serviceFeeMinor,
    grossMinor,
    taxMinor,
    withholdingMinor,
    modality,
    commissionBasis,
    distanceKm,
    fuelLiters,
    odometerAt,
    durationMinutes,
    occurredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'money_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<MoneyEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('platform')) {
      context.handle(
        _platformMeta,
        platform.isAcceptableOrUnknown(data['platform']!, _platformMeta),
      );
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    }
    if (data.containsKey('commission')) {
      context.handle(
        _commissionMeta,
        commission.isAcceptableOrUnknown(data['commission']!, _commissionMeta),
      );
    }
    if (data.containsKey('service_fee_minor')) {
      context.handle(
        _serviceFeeMinorMeta,
        serviceFeeMinor.isAcceptableOrUnknown(
          data['service_fee_minor']!,
          _serviceFeeMinorMeta,
        ),
      );
    }
    if (data.containsKey('gross_minor')) {
      context.handle(
        _grossMinorMeta,
        grossMinor.isAcceptableOrUnknown(data['gross_minor']!, _grossMinorMeta),
      );
    }
    if (data.containsKey('tax_minor')) {
      context.handle(
        _taxMinorMeta,
        taxMinor.isAcceptableOrUnknown(data['tax_minor']!, _taxMinorMeta),
      );
    }
    if (data.containsKey('withholding_minor')) {
      context.handle(
        _withholdingMinorMeta,
        withholdingMinor.isAcceptableOrUnknown(
          data['withholding_minor']!,
          _withholdingMinorMeta,
        ),
      );
    }
    if (data.containsKey('modality')) {
      context.handle(
        _modalityMeta,
        modality.isAcceptableOrUnknown(data['modality']!, _modalityMeta),
      );
    }
    if (data.containsKey('commission_basis')) {
      context.handle(
        _commissionBasisMeta,
        commissionBasis.isAcceptableOrUnknown(
          data['commission_basis']!,
          _commissionBasisMeta,
        ),
      );
    }
    if (data.containsKey('distance_km')) {
      context.handle(
        _distanceKmMeta,
        distanceKm.isAcceptableOrUnknown(data['distance_km']!, _distanceKmMeta),
      );
    }
    if (data.containsKey('fuel_liters')) {
      context.handle(
        _fuelLitersMeta,
        fuelLiters.isAcceptableOrUnknown(data['fuel_liters']!, _fuelLitersMeta),
      );
    }
    if (data.containsKey('odometer_at')) {
      context.handle(
        _odometerAtMeta,
        odometerAt.isAcceptableOrUnknown(data['odometer_at']!, _odometerAtMeta),
      );
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
        _durationMinutesMeta,
        durationMinutes.isAcceptableOrUnknown(
          data['duration_minutes']!,
          _durationMinutesMeta,
        ),
      );
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MoneyEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MoneyEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      platform: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}platform'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      commission: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}commission'],
      )!,
      serviceFeeMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}service_fee_minor'],
      )!,
      grossMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gross_minor'],
      )!,
      taxMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tax_minor'],
      )!,
      withholdingMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}withholding_minor'],
      )!,
      modality: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modality'],
      )!,
      commissionBasis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}commission_basis'],
      )!,
      distanceKm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance_km'],
      )!,
      fuelLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fuel_liters'],
      )!,
      odometerAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}odometer_at'],
      ),
      durationMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_minutes'],
      )!,
      occurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}occurred_at'],
      )!,
    );
  }

  @override
  $MoneyEntriesTable createAlias(String alias) {
    return $MoneyEntriesTable(attachedDatabase, alias);
  }
}

class MoneyEntry extends DataClass implements Insertable<MoneyEntry> {
  final int id;
  final String kind;
  final String category;
  final String platform;
  final int amount;
  final int amountMinor;
  final int commission;
  final int serviceFeeMinor;
  final int grossMinor;
  final int taxMinor;
  final int withholdingMinor;
  final String modality;
  final String commissionBasis;
  final double distanceKm;
  final double fuelLiters;
  final int? odometerAt;
  final int durationMinutes;
  final DateTime occurredAt;
  const MoneyEntry({
    required this.id,
    required this.kind,
    required this.category,
    required this.platform,
    required this.amount,
    required this.amountMinor,
    required this.commission,
    required this.serviceFeeMinor,
    required this.grossMinor,
    required this.taxMinor,
    required this.withholdingMinor,
    required this.modality,
    required this.commissionBasis,
    required this.distanceKm,
    required this.fuelLiters,
    this.odometerAt,
    required this.durationMinutes,
    required this.occurredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['kind'] = Variable<String>(kind);
    map['category'] = Variable<String>(category);
    map['platform'] = Variable<String>(platform);
    map['amount'] = Variable<int>(amount);
    map['amount_minor'] = Variable<int>(amountMinor);
    map['commission'] = Variable<int>(commission);
    map['service_fee_minor'] = Variable<int>(serviceFeeMinor);
    map['gross_minor'] = Variable<int>(grossMinor);
    map['tax_minor'] = Variable<int>(taxMinor);
    map['withholding_minor'] = Variable<int>(withholdingMinor);
    map['modality'] = Variable<String>(modality);
    map['commission_basis'] = Variable<String>(commissionBasis);
    map['distance_km'] = Variable<double>(distanceKm);
    map['fuel_liters'] = Variable<double>(fuelLiters);
    if (!nullToAbsent || odometerAt != null) {
      map['odometer_at'] = Variable<int>(odometerAt);
    }
    map['duration_minutes'] = Variable<int>(durationMinutes);
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    return map;
  }

  MoneyEntriesCompanion toCompanion(bool nullToAbsent) {
    return MoneyEntriesCompanion(
      id: Value(id),
      kind: Value(kind),
      category: Value(category),
      platform: Value(platform),
      amount: Value(amount),
      amountMinor: Value(amountMinor),
      commission: Value(commission),
      serviceFeeMinor: Value(serviceFeeMinor),
      grossMinor: Value(grossMinor),
      taxMinor: Value(taxMinor),
      withholdingMinor: Value(withholdingMinor),
      modality: Value(modality),
      commissionBasis: Value(commissionBasis),
      distanceKm: Value(distanceKm),
      fuelLiters: Value(fuelLiters),
      odometerAt: odometerAt == null && nullToAbsent
          ? const Value.absent()
          : Value(odometerAt),
      durationMinutes: Value(durationMinutes),
      occurredAt: Value(occurredAt),
    );
  }

  factory MoneyEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MoneyEntry(
      id: serializer.fromJson<int>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      category: serializer.fromJson<String>(json['category']),
      platform: serializer.fromJson<String>(json['platform']),
      amount: serializer.fromJson<int>(json['amount']),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
      commission: serializer.fromJson<int>(json['commission']),
      serviceFeeMinor: serializer.fromJson<int>(json['serviceFeeMinor']),
      grossMinor: serializer.fromJson<int>(json['grossMinor']),
      taxMinor: serializer.fromJson<int>(json['taxMinor']),
      withholdingMinor: serializer.fromJson<int>(json['withholdingMinor']),
      modality: serializer.fromJson<String>(json['modality']),
      commissionBasis: serializer.fromJson<String>(json['commissionBasis']),
      distanceKm: serializer.fromJson<double>(json['distanceKm']),
      fuelLiters: serializer.fromJson<double>(json['fuelLiters']),
      odometerAt: serializer.fromJson<int?>(json['odometerAt']),
      durationMinutes: serializer.fromJson<int>(json['durationMinutes']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'kind': serializer.toJson<String>(kind),
      'category': serializer.toJson<String>(category),
      'platform': serializer.toJson<String>(platform),
      'amount': serializer.toJson<int>(amount),
      'amountMinor': serializer.toJson<int>(amountMinor),
      'commission': serializer.toJson<int>(commission),
      'serviceFeeMinor': serializer.toJson<int>(serviceFeeMinor),
      'grossMinor': serializer.toJson<int>(grossMinor),
      'taxMinor': serializer.toJson<int>(taxMinor),
      'withholdingMinor': serializer.toJson<int>(withholdingMinor),
      'modality': serializer.toJson<String>(modality),
      'commissionBasis': serializer.toJson<String>(commissionBasis),
      'distanceKm': serializer.toJson<double>(distanceKm),
      'fuelLiters': serializer.toJson<double>(fuelLiters),
      'odometerAt': serializer.toJson<int?>(odometerAt),
      'durationMinutes': serializer.toJson<int>(durationMinutes),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
    };
  }

  MoneyEntry copyWith({
    int? id,
    String? kind,
    String? category,
    String? platform,
    int? amount,
    int? amountMinor,
    int? commission,
    int? serviceFeeMinor,
    int? grossMinor,
    int? taxMinor,
    int? withholdingMinor,
    String? modality,
    String? commissionBasis,
    double? distanceKm,
    double? fuelLiters,
    Value<int?> odometerAt = const Value.absent(),
    int? durationMinutes,
    DateTime? occurredAt,
  }) => MoneyEntry(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    category: category ?? this.category,
    platform: platform ?? this.platform,
    amount: amount ?? this.amount,
    amountMinor: amountMinor ?? this.amountMinor,
    commission: commission ?? this.commission,
    serviceFeeMinor: serviceFeeMinor ?? this.serviceFeeMinor,
    grossMinor: grossMinor ?? this.grossMinor,
    taxMinor: taxMinor ?? this.taxMinor,
    withholdingMinor: withholdingMinor ?? this.withholdingMinor,
    modality: modality ?? this.modality,
    commissionBasis: commissionBasis ?? this.commissionBasis,
    distanceKm: distanceKm ?? this.distanceKm,
    fuelLiters: fuelLiters ?? this.fuelLiters,
    odometerAt: odometerAt.present ? odometerAt.value : this.odometerAt,
    durationMinutes: durationMinutes ?? this.durationMinutes,
    occurredAt: occurredAt ?? this.occurredAt,
  );
  MoneyEntry copyWithCompanion(MoneyEntriesCompanion data) {
    return MoneyEntry(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      category: data.category.present ? data.category.value : this.category,
      platform: data.platform.present ? data.platform.value : this.platform,
      amount: data.amount.present ? data.amount.value : this.amount,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      commission: data.commission.present
          ? data.commission.value
          : this.commission,
      serviceFeeMinor: data.serviceFeeMinor.present
          ? data.serviceFeeMinor.value
          : this.serviceFeeMinor,
      grossMinor: data.grossMinor.present
          ? data.grossMinor.value
          : this.grossMinor,
      taxMinor: data.taxMinor.present ? data.taxMinor.value : this.taxMinor,
      withholdingMinor: data.withholdingMinor.present
          ? data.withholdingMinor.value
          : this.withholdingMinor,
      modality: data.modality.present ? data.modality.value : this.modality,
      commissionBasis: data.commissionBasis.present
          ? data.commissionBasis.value
          : this.commissionBasis,
      distanceKm: data.distanceKm.present
          ? data.distanceKm.value
          : this.distanceKm,
      fuelLiters: data.fuelLiters.present
          ? data.fuelLiters.value
          : this.fuelLiters,
      odometerAt: data.odometerAt.present
          ? data.odometerAt.value
          : this.odometerAt,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MoneyEntry(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('category: $category, ')
          ..write('platform: $platform, ')
          ..write('amount: $amount, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('commission: $commission, ')
          ..write('serviceFeeMinor: $serviceFeeMinor, ')
          ..write('grossMinor: $grossMinor, ')
          ..write('taxMinor: $taxMinor, ')
          ..write('withholdingMinor: $withholdingMinor, ')
          ..write('modality: $modality, ')
          ..write('commissionBasis: $commissionBasis, ')
          ..write('distanceKm: $distanceKm, ')
          ..write('fuelLiters: $fuelLiters, ')
          ..write('odometerAt: $odometerAt, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('occurredAt: $occurredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    category,
    platform,
    amount,
    amountMinor,
    commission,
    serviceFeeMinor,
    grossMinor,
    taxMinor,
    withholdingMinor,
    modality,
    commissionBasis,
    distanceKm,
    fuelLiters,
    odometerAt,
    durationMinutes,
    occurredAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MoneyEntry &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.category == this.category &&
          other.platform == this.platform &&
          other.amount == this.amount &&
          other.amountMinor == this.amountMinor &&
          other.commission == this.commission &&
          other.serviceFeeMinor == this.serviceFeeMinor &&
          other.grossMinor == this.grossMinor &&
          other.taxMinor == this.taxMinor &&
          other.withholdingMinor == this.withholdingMinor &&
          other.modality == this.modality &&
          other.commissionBasis == this.commissionBasis &&
          other.distanceKm == this.distanceKm &&
          other.fuelLiters == this.fuelLiters &&
          other.odometerAt == this.odometerAt &&
          other.durationMinutes == this.durationMinutes &&
          other.occurredAt == this.occurredAt);
}

class MoneyEntriesCompanion extends UpdateCompanion<MoneyEntry> {
  final Value<int> id;
  final Value<String> kind;
  final Value<String> category;
  final Value<String> platform;
  final Value<int> amount;
  final Value<int> amountMinor;
  final Value<int> commission;
  final Value<int> serviceFeeMinor;
  final Value<int> grossMinor;
  final Value<int> taxMinor;
  final Value<int> withholdingMinor;
  final Value<String> modality;
  final Value<String> commissionBasis;
  final Value<double> distanceKm;
  final Value<double> fuelLiters;
  final Value<int?> odometerAt;
  final Value<int> durationMinutes;
  final Value<DateTime> occurredAt;
  const MoneyEntriesCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.category = const Value.absent(),
    this.platform = const Value.absent(),
    this.amount = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.commission = const Value.absent(),
    this.serviceFeeMinor = const Value.absent(),
    this.grossMinor = const Value.absent(),
    this.taxMinor = const Value.absent(),
    this.withholdingMinor = const Value.absent(),
    this.modality = const Value.absent(),
    this.commissionBasis = const Value.absent(),
    this.distanceKm = const Value.absent(),
    this.fuelLiters = const Value.absent(),
    this.odometerAt = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.occurredAt = const Value.absent(),
  });
  MoneyEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String kind,
    required String category,
    this.platform = const Value.absent(),
    required int amount,
    this.amountMinor = const Value.absent(),
    this.commission = const Value.absent(),
    this.serviceFeeMinor = const Value.absent(),
    this.grossMinor = const Value.absent(),
    this.taxMinor = const Value.absent(),
    this.withholdingMinor = const Value.absent(),
    this.modality = const Value.absent(),
    this.commissionBasis = const Value.absent(),
    this.distanceKm = const Value.absent(),
    this.fuelLiters = const Value.absent(),
    this.odometerAt = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.occurredAt = const Value.absent(),
  }) : kind = Value(kind),
       category = Value(category),
       amount = Value(amount);
  static Insertable<MoneyEntry> custom({
    Expression<int>? id,
    Expression<String>? kind,
    Expression<String>? category,
    Expression<String>? platform,
    Expression<int>? amount,
    Expression<int>? amountMinor,
    Expression<int>? commission,
    Expression<int>? serviceFeeMinor,
    Expression<int>? grossMinor,
    Expression<int>? taxMinor,
    Expression<int>? withholdingMinor,
    Expression<String>? modality,
    Expression<String>? commissionBasis,
    Expression<double>? distanceKm,
    Expression<double>? fuelLiters,
    Expression<int>? odometerAt,
    Expression<int>? durationMinutes,
    Expression<DateTime>? occurredAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (category != null) 'category': category,
      if (platform != null) 'platform': platform,
      if (amount != null) 'amount': amount,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (commission != null) 'commission': commission,
      if (serviceFeeMinor != null) 'service_fee_minor': serviceFeeMinor,
      if (grossMinor != null) 'gross_minor': grossMinor,
      if (taxMinor != null) 'tax_minor': taxMinor,
      if (withholdingMinor != null) 'withholding_minor': withholdingMinor,
      if (modality != null) 'modality': modality,
      if (commissionBasis != null) 'commission_basis': commissionBasis,
      if (distanceKm != null) 'distance_km': distanceKm,
      if (fuelLiters != null) 'fuel_liters': fuelLiters,
      if (odometerAt != null) 'odometer_at': odometerAt,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (occurredAt != null) 'occurred_at': occurredAt,
    });
  }

  MoneyEntriesCompanion copyWith({
    Value<int>? id,
    Value<String>? kind,
    Value<String>? category,
    Value<String>? platform,
    Value<int>? amount,
    Value<int>? amountMinor,
    Value<int>? commission,
    Value<int>? serviceFeeMinor,
    Value<int>? grossMinor,
    Value<int>? taxMinor,
    Value<int>? withholdingMinor,
    Value<String>? modality,
    Value<String>? commissionBasis,
    Value<double>? distanceKm,
    Value<double>? fuelLiters,
    Value<int?>? odometerAt,
    Value<int>? durationMinutes,
    Value<DateTime>? occurredAt,
  }) {
    return MoneyEntriesCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      category: category ?? this.category,
      platform: platform ?? this.platform,
      amount: amount ?? this.amount,
      amountMinor: amountMinor ?? this.amountMinor,
      commission: commission ?? this.commission,
      serviceFeeMinor: serviceFeeMinor ?? this.serviceFeeMinor,
      grossMinor: grossMinor ?? this.grossMinor,
      taxMinor: taxMinor ?? this.taxMinor,
      withholdingMinor: withholdingMinor ?? this.withholdingMinor,
      modality: modality ?? this.modality,
      commissionBasis: commissionBasis ?? this.commissionBasis,
      distanceKm: distanceKm ?? this.distanceKm,
      fuelLiters: fuelLiters ?? this.fuelLiters,
      odometerAt: odometerAt ?? this.odometerAt,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      occurredAt: occurredAt ?? this.occurredAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (platform.present) {
      map['platform'] = Variable<String>(platform.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (commission.present) {
      map['commission'] = Variable<int>(commission.value);
    }
    if (serviceFeeMinor.present) {
      map['service_fee_minor'] = Variable<int>(serviceFeeMinor.value);
    }
    if (grossMinor.present) {
      map['gross_minor'] = Variable<int>(grossMinor.value);
    }
    if (taxMinor.present) {
      map['tax_minor'] = Variable<int>(taxMinor.value);
    }
    if (withholdingMinor.present) {
      map['withholding_minor'] = Variable<int>(withholdingMinor.value);
    }
    if (modality.present) {
      map['modality'] = Variable<String>(modality.value);
    }
    if (commissionBasis.present) {
      map['commission_basis'] = Variable<String>(commissionBasis.value);
    }
    if (distanceKm.present) {
      map['distance_km'] = Variable<double>(distanceKm.value);
    }
    if (fuelLiters.present) {
      map['fuel_liters'] = Variable<double>(fuelLiters.value);
    }
    if (odometerAt.present) {
      map['odometer_at'] = Variable<int>(odometerAt.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MoneyEntriesCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('category: $category, ')
          ..write('platform: $platform, ')
          ..write('amount: $amount, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('commission: $commission, ')
          ..write('serviceFeeMinor: $serviceFeeMinor, ')
          ..write('grossMinor: $grossMinor, ')
          ..write('taxMinor: $taxMinor, ')
          ..write('withholdingMinor: $withholdingMinor, ')
          ..write('modality: $modality, ')
          ..write('commissionBasis: $commissionBasis, ')
          ..write('distanceKm: $distanceKm, ')
          ..write('fuelLiters: $fuelLiters, ')
          ..write('odometerAt: $odometerAt, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('occurredAt: $occurredAt')
          ..write(')'))
        .toString();
  }
}

class $VehiclesTable extends Vehicles with TableInfo<$VehiclesTable, Vehicle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehiclesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
    'brand',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Automóvil'),
  );
  static const VerificationMeta _fuelTypeMeta = const VerificationMeta(
    'fuelType',
  );
  @override
  late final GeneratedColumn<String> fuelType = GeneratedColumn<String>(
    'fuel_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Gasolina'),
  );
  static const VerificationMeta _odometerMeta = const VerificationMeta(
    'odometer',
  );
  @override
  late final GeneratedColumn<int> odometer = GeneratedColumn<int>(
    'odometer',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    brand,
    model,
    year,
    type,
    fuelType,
    odometer,
    imagePath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Vehicle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('brand')) {
      context.handle(
        _brandMeta,
        brand.isAcceptableOrUnknown(data['brand']!, _brandMeta),
      );
    } else if (isInserting) {
      context.missing(_brandMeta);
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    } else if (isInserting) {
      context.missing(_modelMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    }
    if (data.containsKey('fuel_type')) {
      context.handle(
        _fuelTypeMeta,
        fuelType.isAcceptableOrUnknown(data['fuel_type']!, _fuelTypeMeta),
      );
    }
    if (data.containsKey('odometer')) {
      context.handle(
        _odometerMeta,
        odometer.isAcceptableOrUnknown(data['odometer']!, _odometerMeta),
      );
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Vehicle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Vehicle(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      brand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand'],
      )!,
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      fuelType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fuel_type'],
      )!,
      odometer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}odometer'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
    );
  }

  @override
  $VehiclesTable createAlias(String alias) {
    return $VehiclesTable(attachedDatabase, alias);
  }
}

class Vehicle extends DataClass implements Insertable<Vehicle> {
  final int id;
  final String brand;
  final String model;
  final int year;
  final String type;
  final String fuelType;
  final int odometer;
  final String? imagePath;
  const Vehicle({
    required this.id,
    required this.brand,
    required this.model,
    required this.year,
    required this.type,
    required this.fuelType,
    required this.odometer,
    this.imagePath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['brand'] = Variable<String>(brand);
    map['model'] = Variable<String>(model);
    map['year'] = Variable<int>(year);
    map['type'] = Variable<String>(type);
    map['fuel_type'] = Variable<String>(fuelType);
    map['odometer'] = Variable<int>(odometer);
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    return map;
  }

  VehiclesCompanion toCompanion(bool nullToAbsent) {
    return VehiclesCompanion(
      id: Value(id),
      brand: Value(brand),
      model: Value(model),
      year: Value(year),
      type: Value(type),
      fuelType: Value(fuelType),
      odometer: Value(odometer),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
    );
  }

  factory Vehicle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Vehicle(
      id: serializer.fromJson<int>(json['id']),
      brand: serializer.fromJson<String>(json['brand']),
      model: serializer.fromJson<String>(json['model']),
      year: serializer.fromJson<int>(json['year']),
      type: serializer.fromJson<String>(json['type']),
      fuelType: serializer.fromJson<String>(json['fuelType']),
      odometer: serializer.fromJson<int>(json['odometer']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'brand': serializer.toJson<String>(brand),
      'model': serializer.toJson<String>(model),
      'year': serializer.toJson<int>(year),
      'type': serializer.toJson<String>(type),
      'fuelType': serializer.toJson<String>(fuelType),
      'odometer': serializer.toJson<int>(odometer),
      'imagePath': serializer.toJson<String?>(imagePath),
    };
  }

  Vehicle copyWith({
    int? id,
    String? brand,
    String? model,
    int? year,
    String? type,
    String? fuelType,
    int? odometer,
    Value<String?> imagePath = const Value.absent(),
  }) => Vehicle(
    id: id ?? this.id,
    brand: brand ?? this.brand,
    model: model ?? this.model,
    year: year ?? this.year,
    type: type ?? this.type,
    fuelType: fuelType ?? this.fuelType,
    odometer: odometer ?? this.odometer,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
  );
  Vehicle copyWithCompanion(VehiclesCompanion data) {
    return Vehicle(
      id: data.id.present ? data.id.value : this.id,
      brand: data.brand.present ? data.brand.value : this.brand,
      model: data.model.present ? data.model.value : this.model,
      year: data.year.present ? data.year.value : this.year,
      type: data.type.present ? data.type.value : this.type,
      fuelType: data.fuelType.present ? data.fuelType.value : this.fuelType,
      odometer: data.odometer.present ? data.odometer.value : this.odometer,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Vehicle(')
          ..write('id: $id, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('year: $year, ')
          ..write('type: $type, ')
          ..write('fuelType: $fuelType, ')
          ..write('odometer: $odometer, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, brand, model, year, type, fuelType, odometer, imagePath);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Vehicle &&
          other.id == this.id &&
          other.brand == this.brand &&
          other.model == this.model &&
          other.year == this.year &&
          other.type == this.type &&
          other.fuelType == this.fuelType &&
          other.odometer == this.odometer &&
          other.imagePath == this.imagePath);
}

class VehiclesCompanion extends UpdateCompanion<Vehicle> {
  final Value<int> id;
  final Value<String> brand;
  final Value<String> model;
  final Value<int> year;
  final Value<String> type;
  final Value<String> fuelType;
  final Value<int> odometer;
  final Value<String?> imagePath;
  const VehiclesCompanion({
    this.id = const Value.absent(),
    this.brand = const Value.absent(),
    this.model = const Value.absent(),
    this.year = const Value.absent(),
    this.type = const Value.absent(),
    this.fuelType = const Value.absent(),
    this.odometer = const Value.absent(),
    this.imagePath = const Value.absent(),
  });
  VehiclesCompanion.insert({
    this.id = const Value.absent(),
    required String brand,
    required String model,
    required int year,
    this.type = const Value.absent(),
    this.fuelType = const Value.absent(),
    this.odometer = const Value.absent(),
    this.imagePath = const Value.absent(),
  }) : brand = Value(brand),
       model = Value(model),
       year = Value(year);
  static Insertable<Vehicle> custom({
    Expression<int>? id,
    Expression<String>? brand,
    Expression<String>? model,
    Expression<int>? year,
    Expression<String>? type,
    Expression<String>? fuelType,
    Expression<int>? odometer,
    Expression<String>? imagePath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (brand != null) 'brand': brand,
      if (model != null) 'model': model,
      if (year != null) 'year': year,
      if (type != null) 'type': type,
      if (fuelType != null) 'fuel_type': fuelType,
      if (odometer != null) 'odometer': odometer,
      if (imagePath != null) 'image_path': imagePath,
    });
  }

  VehiclesCompanion copyWith({
    Value<int>? id,
    Value<String>? brand,
    Value<String>? model,
    Value<int>? year,
    Value<String>? type,
    Value<String>? fuelType,
    Value<int>? odometer,
    Value<String?>? imagePath,
  }) {
    return VehiclesCompanion(
      id: id ?? this.id,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      year: year ?? this.year,
      type: type ?? this.type,
      fuelType: fuelType ?? this.fuelType,
      odometer: odometer ?? this.odometer,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (fuelType.present) {
      map['fuel_type'] = Variable<String>(fuelType.value);
    }
    if (odometer.present) {
      map['odometer'] = Variable<int>(odometer.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehiclesCompanion(')
          ..write('id: $id, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('year: $year, ')
          ..write('type: $type, ')
          ..write('fuelType: $fuelType, ')
          ..write('odometer: $odometer, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }
}

class $MaintenanceRecordsTable extends MaintenanceRecords
    with TableInfo<$MaintenanceRecordsTable, MaintenanceRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MaintenanceRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<DateTime> dueAt = GeneratedColumn<DateTime>(
    'due_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dueOdometerMeta = const VerificationMeta(
    'dueOdometer',
  );
  @override
  late final GeneratedColumn<int> dueOdometer = GeneratedColumn<int>(
    'due_odometer',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _odometerMeta = const VerificationMeta(
    'odometer',
  );
  @override
  late final GeneratedColumn<int> odometer = GeneratedColumn<int>(
    'odometer',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _costMeta = const VerificationMeta('cost');
  @override
  late final GeneratedColumn<int> cost = GeneratedColumn<int>(
    'cost',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    title,
    description,
    dueAt,
    dueOdometer,
    completedAt,
    odometer,
    cost,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'maintenance_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<MaintenanceRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    }
    if (data.containsKey('due_odometer')) {
      context.handle(
        _dueOdometerMeta,
        dueOdometer.isAcceptableOrUnknown(
          data['due_odometer']!,
          _dueOdometerMeta,
        ),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('odometer')) {
      context.handle(
        _odometerMeta,
        odometer.isAcceptableOrUnknown(data['odometer']!, _odometerMeta),
      );
    }
    if (data.containsKey('cost')) {
      context.handle(
        _costMeta,
        cost.isAcceptableOrUnknown(data['cost']!, _costMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MaintenanceRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MaintenanceRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_at'],
      ),
      dueOdometer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}due_odometer'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      odometer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}odometer'],
      ),
      cost: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cost'],
      ),
    );
  }

  @override
  $MaintenanceRecordsTable createAlias(String alias) {
    return $MaintenanceRecordsTable(attachedDatabase, alias);
  }
}

class MaintenanceRecord extends DataClass
    implements Insertable<MaintenanceRecord> {
  final int id;
  final String kind;
  final String title;
  final String description;
  final DateTime? dueAt;
  final int? dueOdometer;
  final DateTime? completedAt;
  final int? odometer;
  final int? cost;
  const MaintenanceRecord({
    required this.id,
    required this.kind,
    required this.title,
    required this.description,
    this.dueAt,
    this.dueOdometer,
    this.completedAt,
    this.odometer,
    this.cost,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['kind'] = Variable<String>(kind);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || dueAt != null) {
      map['due_at'] = Variable<DateTime>(dueAt);
    }
    if (!nullToAbsent || dueOdometer != null) {
      map['due_odometer'] = Variable<int>(dueOdometer);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    if (!nullToAbsent || odometer != null) {
      map['odometer'] = Variable<int>(odometer);
    }
    if (!nullToAbsent || cost != null) {
      map['cost'] = Variable<int>(cost);
    }
    return map;
  }

  MaintenanceRecordsCompanion toCompanion(bool nullToAbsent) {
    return MaintenanceRecordsCompanion(
      id: Value(id),
      kind: Value(kind),
      title: Value(title),
      description: Value(description),
      dueAt: dueAt == null && nullToAbsent
          ? const Value.absent()
          : Value(dueAt),
      dueOdometer: dueOdometer == null && nullToAbsent
          ? const Value.absent()
          : Value(dueOdometer),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      odometer: odometer == null && nullToAbsent
          ? const Value.absent()
          : Value(odometer),
      cost: cost == null && nullToAbsent ? const Value.absent() : Value(cost),
    );
  }

  factory MaintenanceRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MaintenanceRecord(
      id: serializer.fromJson<int>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      dueAt: serializer.fromJson<DateTime?>(json['dueAt']),
      dueOdometer: serializer.fromJson<int?>(json['dueOdometer']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      odometer: serializer.fromJson<int?>(json['odometer']),
      cost: serializer.fromJson<int?>(json['cost']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'kind': serializer.toJson<String>(kind),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'dueAt': serializer.toJson<DateTime?>(dueAt),
      'dueOdometer': serializer.toJson<int?>(dueOdometer),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'odometer': serializer.toJson<int?>(odometer),
      'cost': serializer.toJson<int?>(cost),
    };
  }

  MaintenanceRecord copyWith({
    int? id,
    String? kind,
    String? title,
    String? description,
    Value<DateTime?> dueAt = const Value.absent(),
    Value<int?> dueOdometer = const Value.absent(),
    Value<DateTime?> completedAt = const Value.absent(),
    Value<int?> odometer = const Value.absent(),
    Value<int?> cost = const Value.absent(),
  }) => MaintenanceRecord(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    title: title ?? this.title,
    description: description ?? this.description,
    dueAt: dueAt.present ? dueAt.value : this.dueAt,
    dueOdometer: dueOdometer.present ? dueOdometer.value : this.dueOdometer,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    odometer: odometer.present ? odometer.value : this.odometer,
    cost: cost.present ? cost.value : this.cost,
  );
  MaintenanceRecord copyWithCompanion(MaintenanceRecordsCompanion data) {
    return MaintenanceRecord(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      dueOdometer: data.dueOdometer.present
          ? data.dueOdometer.value
          : this.dueOdometer,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      odometer: data.odometer.present ? data.odometer.value : this.odometer,
      cost: data.cost.present ? data.cost.value : this.cost,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MaintenanceRecord(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('dueAt: $dueAt, ')
          ..write('dueOdometer: $dueOdometer, ')
          ..write('completedAt: $completedAt, ')
          ..write('odometer: $odometer, ')
          ..write('cost: $cost')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    title,
    description,
    dueAt,
    dueOdometer,
    completedAt,
    odometer,
    cost,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MaintenanceRecord &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.title == this.title &&
          other.description == this.description &&
          other.dueAt == this.dueAt &&
          other.dueOdometer == this.dueOdometer &&
          other.completedAt == this.completedAt &&
          other.odometer == this.odometer &&
          other.cost == this.cost);
}

class MaintenanceRecordsCompanion extends UpdateCompanion<MaintenanceRecord> {
  final Value<int> id;
  final Value<String> kind;
  final Value<String> title;
  final Value<String> description;
  final Value<DateTime?> dueAt;
  final Value<int?> dueOdometer;
  final Value<DateTime?> completedAt;
  final Value<int?> odometer;
  final Value<int?> cost;
  const MaintenanceRecordsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.dueOdometer = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.odometer = const Value.absent(),
    this.cost = const Value.absent(),
  });
  MaintenanceRecordsCompanion.insert({
    this.id = const Value.absent(),
    required String kind,
    required String title,
    this.description = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.dueOdometer = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.odometer = const Value.absent(),
    this.cost = const Value.absent(),
  }) : kind = Value(kind),
       title = Value(title);
  static Insertable<MaintenanceRecord> custom({
    Expression<int>? id,
    Expression<String>? kind,
    Expression<String>? title,
    Expression<String>? description,
    Expression<DateTime>? dueAt,
    Expression<int>? dueOdometer,
    Expression<DateTime>? completedAt,
    Expression<int>? odometer,
    Expression<int>? cost,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (dueAt != null) 'due_at': dueAt,
      if (dueOdometer != null) 'due_odometer': dueOdometer,
      if (completedAt != null) 'completed_at': completedAt,
      if (odometer != null) 'odometer': odometer,
      if (cost != null) 'cost': cost,
    });
  }

  MaintenanceRecordsCompanion copyWith({
    Value<int>? id,
    Value<String>? kind,
    Value<String>? title,
    Value<String>? description,
    Value<DateTime?>? dueAt,
    Value<int?>? dueOdometer,
    Value<DateTime?>? completedAt,
    Value<int?>? odometer,
    Value<int?>? cost,
  }) {
    return MaintenanceRecordsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      description: description ?? this.description,
      dueAt: dueAt ?? this.dueAt,
      dueOdometer: dueOdometer ?? this.dueOdometer,
      completedAt: completedAt ?? this.completedAt,
      odometer: odometer ?? this.odometer,
      cost: cost ?? this.cost,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    if (dueOdometer.present) {
      map['due_odometer'] = Variable<int>(dueOdometer.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (odometer.present) {
      map['odometer'] = Variable<int>(odometer.value);
    }
    if (cost.present) {
      map['cost'] = Variable<int>(cost.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MaintenanceRecordsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('dueAt: $dueAt, ')
          ..write('dueOdometer: $dueOdometer, ')
          ..write('completedAt: $completedAt, ')
          ..write('odometer: $odometer, ')
          ..write('cost: $cost')
          ..write(')'))
        .toString();
  }
}

class $ShiftsTable extends Shifts with TableInfo<$ShiftsTable, Shift> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShiftsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pausedAtMeta = const VerificationMeta(
    'pausedAt',
  );
  @override
  late final GeneratedColumn<DateTime> pausedAt = GeneratedColumn<DateTime>(
    'paused_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pausedSecondsMeta = const VerificationMeta(
    'pausedSeconds',
  );
  @override
  late final GeneratedColumn<int> pausedSeconds = GeneratedColumn<int>(
    'paused_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _dailyGoalMeta = const VerificationMeta(
    'dailyGoal',
  );
  @override
  late final GeneratedColumn<int> dailyGoal = GeneratedColumn<int>(
    'daily_goal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(200000),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startedAt,
    endedAt,
    pausedAt,
    pausedSeconds,
    status,
    dailyGoal,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shifts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Shift> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('paused_at')) {
      context.handle(
        _pausedAtMeta,
        pausedAt.isAcceptableOrUnknown(data['paused_at']!, _pausedAtMeta),
      );
    }
    if (data.containsKey('paused_seconds')) {
      context.handle(
        _pausedSecondsMeta,
        pausedSeconds.isAcceptableOrUnknown(
          data['paused_seconds']!,
          _pausedSecondsMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('daily_goal')) {
      context.handle(
        _dailyGoalMeta,
        dailyGoal.isAcceptableOrUnknown(data['daily_goal']!, _dailyGoalMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Shift map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Shift(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      pausedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paused_at'],
      ),
      pausedSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paused_seconds'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      dailyGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_goal'],
      )!,
    );
  }

  @override
  $ShiftsTable createAlias(String alias) {
    return $ShiftsTable(attachedDatabase, alias);
  }
}

class Shift extends DataClass implements Insertable<Shift> {
  final int id;
  final DateTime startedAt;
  final DateTime? endedAt;
  final DateTime? pausedAt;
  final int pausedSeconds;
  final String status;
  final int dailyGoal;
  const Shift({
    required this.id,
    required this.startedAt,
    this.endedAt,
    this.pausedAt,
    required this.pausedSeconds,
    required this.status,
    required this.dailyGoal,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    if (!nullToAbsent || pausedAt != null) {
      map['paused_at'] = Variable<DateTime>(pausedAt);
    }
    map['paused_seconds'] = Variable<int>(pausedSeconds);
    map['status'] = Variable<String>(status);
    map['daily_goal'] = Variable<int>(dailyGoal);
    return map;
  }

  ShiftsCompanion toCompanion(bool nullToAbsent) {
    return ShiftsCompanion(
      id: Value(id),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      pausedAt: pausedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(pausedAt),
      pausedSeconds: Value(pausedSeconds),
      status: Value(status),
      dailyGoal: Value(dailyGoal),
    );
  }

  factory Shift.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Shift(
      id: serializer.fromJson<int>(json['id']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      pausedAt: serializer.fromJson<DateTime?>(json['pausedAt']),
      pausedSeconds: serializer.fromJson<int>(json['pausedSeconds']),
      status: serializer.fromJson<String>(json['status']),
      dailyGoal: serializer.fromJson<int>(json['dailyGoal']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'pausedAt': serializer.toJson<DateTime?>(pausedAt),
      'pausedSeconds': serializer.toJson<int>(pausedSeconds),
      'status': serializer.toJson<String>(status),
      'dailyGoal': serializer.toJson<int>(dailyGoal),
    };
  }

  Shift copyWith({
    int? id,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    Value<DateTime?> pausedAt = const Value.absent(),
    int? pausedSeconds,
    String? status,
    int? dailyGoal,
  }) => Shift(
    id: id ?? this.id,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    pausedAt: pausedAt.present ? pausedAt.value : this.pausedAt,
    pausedSeconds: pausedSeconds ?? this.pausedSeconds,
    status: status ?? this.status,
    dailyGoal: dailyGoal ?? this.dailyGoal,
  );
  Shift copyWithCompanion(ShiftsCompanion data) {
    return Shift(
      id: data.id.present ? data.id.value : this.id,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      pausedAt: data.pausedAt.present ? data.pausedAt.value : this.pausedAt,
      pausedSeconds: data.pausedSeconds.present
          ? data.pausedSeconds.value
          : this.pausedSeconds,
      status: data.status.present ? data.status.value : this.status,
      dailyGoal: data.dailyGoal.present ? data.dailyGoal.value : this.dailyGoal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Shift(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('pausedAt: $pausedAt, ')
          ..write('pausedSeconds: $pausedSeconds, ')
          ..write('status: $status, ')
          ..write('dailyGoal: $dailyGoal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    startedAt,
    endedAt,
    pausedAt,
    pausedSeconds,
    status,
    dailyGoal,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Shift &&
          other.id == this.id &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.pausedAt == this.pausedAt &&
          other.pausedSeconds == this.pausedSeconds &&
          other.status == this.status &&
          other.dailyGoal == this.dailyGoal);
}

class ShiftsCompanion extends UpdateCompanion<Shift> {
  final Value<int> id;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<DateTime?> pausedAt;
  final Value<int> pausedSeconds;
  final Value<String> status;
  final Value<int> dailyGoal;
  const ShiftsCompanion({
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.pausedAt = const Value.absent(),
    this.pausedSeconds = const Value.absent(),
    this.status = const Value.absent(),
    this.dailyGoal = const Value.absent(),
  });
  ShiftsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.pausedAt = const Value.absent(),
    this.pausedSeconds = const Value.absent(),
    this.status = const Value.absent(),
    this.dailyGoal = const Value.absent(),
  }) : startedAt = Value(startedAt);
  static Insertable<Shift> custom({
    Expression<int>? id,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<DateTime>? pausedAt,
    Expression<int>? pausedSeconds,
    Expression<String>? status,
    Expression<int>? dailyGoal,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (pausedAt != null) 'paused_at': pausedAt,
      if (pausedSeconds != null) 'paused_seconds': pausedSeconds,
      if (status != null) 'status': status,
      if (dailyGoal != null) 'daily_goal': dailyGoal,
    });
  }

  ShiftsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<DateTime?>? pausedAt,
    Value<int>? pausedSeconds,
    Value<String>? status,
    Value<int>? dailyGoal,
  }) {
    return ShiftsCompanion(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      pausedAt: pausedAt ?? this.pausedAt,
      pausedSeconds: pausedSeconds ?? this.pausedSeconds,
      status: status ?? this.status,
      dailyGoal: dailyGoal ?? this.dailyGoal,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (pausedAt.present) {
      map['paused_at'] = Variable<DateTime>(pausedAt.value);
    }
    if (pausedSeconds.present) {
      map['paused_seconds'] = Variable<int>(pausedSeconds.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (dailyGoal.present) {
      map['daily_goal'] = Variable<int>(dailyGoal.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShiftsCompanion(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('pausedAt: $pausedAt, ')
          ..write('pausedSeconds: $pausedSeconds, ')
          ..write('status: $status, ')
          ..write('dailyGoal: $dailyGoal')
          ..write(')'))
        .toString();
  }
}

class $GoalsTable extends Goals with TableInfo<$GoalsTable, Goal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GoalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetMeta = const VerificationMeta('target');
  @override
  late final GeneratedColumn<int> target = GeneratedColumn<int>(
    'target',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _savedMeta = const VerificationMeta('saved');
  @override
  late final GeneratedColumn<int> saved = GeneratedColumn<int>(
    'saved',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<DateTime> dueAt = GeneratedColumn<DateTime>(
    'due_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, title, target, saved, dueAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'goals';
  @override
  VerificationContext validateIntegrity(
    Insertable<Goal> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('target')) {
      context.handle(
        _targetMeta,
        target.isAcceptableOrUnknown(data['target']!, _targetMeta),
      );
    } else if (isInserting) {
      context.missing(_targetMeta);
    }
    if (data.containsKey('saved')) {
      context.handle(
        _savedMeta,
        saved.isAcceptableOrUnknown(data['saved']!, _savedMeta),
      );
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Goal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Goal(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      target: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target'],
      )!,
      saved: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}saved'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_at'],
      ),
    );
  }

  @override
  $GoalsTable createAlias(String alias) {
    return $GoalsTable(attachedDatabase, alias);
  }
}

class Goal extends DataClass implements Insertable<Goal> {
  final int id;
  final String title;
  final int target;
  final int saved;
  final DateTime? dueAt;
  const Goal({
    required this.id,
    required this.title,
    required this.target,
    required this.saved,
    this.dueAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['target'] = Variable<int>(target);
    map['saved'] = Variable<int>(saved);
    if (!nullToAbsent || dueAt != null) {
      map['due_at'] = Variable<DateTime>(dueAt);
    }
    return map;
  }

  GoalsCompanion toCompanion(bool nullToAbsent) {
    return GoalsCompanion(
      id: Value(id),
      title: Value(title),
      target: Value(target),
      saved: Value(saved),
      dueAt: dueAt == null && nullToAbsent
          ? const Value.absent()
          : Value(dueAt),
    );
  }

  factory Goal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Goal(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      target: serializer.fromJson<int>(json['target']),
      saved: serializer.fromJson<int>(json['saved']),
      dueAt: serializer.fromJson<DateTime?>(json['dueAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'target': serializer.toJson<int>(target),
      'saved': serializer.toJson<int>(saved),
      'dueAt': serializer.toJson<DateTime?>(dueAt),
    };
  }

  Goal copyWith({
    int? id,
    String? title,
    int? target,
    int? saved,
    Value<DateTime?> dueAt = const Value.absent(),
  }) => Goal(
    id: id ?? this.id,
    title: title ?? this.title,
    target: target ?? this.target,
    saved: saved ?? this.saved,
    dueAt: dueAt.present ? dueAt.value : this.dueAt,
  );
  Goal copyWithCompanion(GoalsCompanion data) {
    return Goal(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      target: data.target.present ? data.target.value : this.target,
      saved: data.saved.present ? data.saved.value : this.saved,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Goal(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('target: $target, ')
          ..write('saved: $saved, ')
          ..write('dueAt: $dueAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, target, saved, dueAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Goal &&
          other.id == this.id &&
          other.title == this.title &&
          other.target == this.target &&
          other.saved == this.saved &&
          other.dueAt == this.dueAt);
}

class GoalsCompanion extends UpdateCompanion<Goal> {
  final Value<int> id;
  final Value<String> title;
  final Value<int> target;
  final Value<int> saved;
  final Value<DateTime?> dueAt;
  const GoalsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.target = const Value.absent(),
    this.saved = const Value.absent(),
    this.dueAt = const Value.absent(),
  });
  GoalsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required int target,
    this.saved = const Value.absent(),
    this.dueAt = const Value.absent(),
  }) : title = Value(title),
       target = Value(target);
  static Insertable<Goal> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<int>? target,
    Expression<int>? saved,
    Expression<DateTime>? dueAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (target != null) 'target': target,
      if (saved != null) 'saved': saved,
      if (dueAt != null) 'due_at': dueAt,
    });
  }

  GoalsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<int>? target,
    Value<int>? saved,
    Value<DateTime?>? dueAt,
  }) {
    return GoalsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      target: target ?? this.target,
      saved: saved ?? this.saved,
      dueAt: dueAt ?? this.dueAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (target.present) {
      map['target'] = Variable<int>(target.value);
    }
    if (saved.present) {
      map['saved'] = Variable<int>(saved.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GoalsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('target: $target, ')
          ..write('saved: $saved, ')
          ..write('dueAt: $dueAt')
          ..write(')'))
        .toString();
  }
}

class $PlatformSettingsTable extends PlatformSettings
    with TableInfo<$PlatformSettingsTable, PlatformSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlatformSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _countryCodeMeta = const VerificationMeta(
    'countryCode',
  );
  @override
  late final GeneratedColumn<String> countryCode = GeneratedColumn<String>(
    'country_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modalityMeta = const VerificationMeta(
    'modality',
  );
  @override
  late final GeneratedColumn<String> modality = GeneratedColumn<String>(
    'modality',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _feeTypeMeta = const VerificationMeta(
    'feeType',
  );
  @override
  late final GeneratedColumn<String> feeType = GeneratedColumn<String>(
    'fee_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('percent'),
  );
  static const VerificationMeta _rateMeta = const VerificationMeta('rate');
  @override
  late final GeneratedColumn<double> rate = GeneratedColumn<double>(
    'rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _fixedMinorMeta = const VerificationMeta(
    'fixedMinor',
  );
  @override
  late final GeneratedColumn<int> fixedMinor = GeneratedColumn<int>(
    'fixed_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _confirmedMeta = const VerificationMeta(
    'confirmed',
  );
  @override
  late final GeneratedColumn<bool> confirmed = GeneratedColumn<bool>(
    'confirmed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("confirmed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    countryCode,
    name,
    modality,
    feeType,
    rate,
    fixedMinor,
    confirmed,
    enabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'platform_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlatformSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('country_code')) {
      context.handle(
        _countryCodeMeta,
        countryCode.isAcceptableOrUnknown(
          data['country_code']!,
          _countryCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_countryCodeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('modality')) {
      context.handle(
        _modalityMeta,
        modality.isAcceptableOrUnknown(data['modality']!, _modalityMeta),
      );
    } else if (isInserting) {
      context.missing(_modalityMeta);
    }
    if (data.containsKey('fee_type')) {
      context.handle(
        _feeTypeMeta,
        feeType.isAcceptableOrUnknown(data['fee_type']!, _feeTypeMeta),
      );
    }
    if (data.containsKey('rate')) {
      context.handle(
        _rateMeta,
        rate.isAcceptableOrUnknown(data['rate']!, _rateMeta),
      );
    }
    if (data.containsKey('fixed_minor')) {
      context.handle(
        _fixedMinorMeta,
        fixedMinor.isAcceptableOrUnknown(data['fixed_minor']!, _fixedMinorMeta),
      );
    }
    if (data.containsKey('confirmed')) {
      context.handle(
        _confirmedMeta,
        confirmed.isAcceptableOrUnknown(data['confirmed']!, _confirmedMeta),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlatformSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlatformSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      countryCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country_code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      modality: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modality'],
      )!,
      feeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fee_type'],
      )!,
      rate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rate'],
      )!,
      fixedMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fixed_minor'],
      )!,
      confirmed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}confirmed'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
    );
  }

  @override
  $PlatformSettingsTable createAlias(String alias) {
    return $PlatformSettingsTable(attachedDatabase, alias);
  }
}

class PlatformSetting extends DataClass implements Insertable<PlatformSetting> {
  final int id;
  final String countryCode;
  final String name;
  final String modality;
  final String feeType;
  final double rate;
  final int fixedMinor;
  final bool confirmed;
  final bool enabled;
  const PlatformSetting({
    required this.id,
    required this.countryCode,
    required this.name,
    required this.modality,
    required this.feeType,
    required this.rate,
    required this.fixedMinor,
    required this.confirmed,
    required this.enabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['country_code'] = Variable<String>(countryCode);
    map['name'] = Variable<String>(name);
    map['modality'] = Variable<String>(modality);
    map['fee_type'] = Variable<String>(feeType);
    map['rate'] = Variable<double>(rate);
    map['fixed_minor'] = Variable<int>(fixedMinor);
    map['confirmed'] = Variable<bool>(confirmed);
    map['enabled'] = Variable<bool>(enabled);
    return map;
  }

  PlatformSettingsCompanion toCompanion(bool nullToAbsent) {
    return PlatformSettingsCompanion(
      id: Value(id),
      countryCode: Value(countryCode),
      name: Value(name),
      modality: Value(modality),
      feeType: Value(feeType),
      rate: Value(rate),
      fixedMinor: Value(fixedMinor),
      confirmed: Value(confirmed),
      enabled: Value(enabled),
    );
  }

  factory PlatformSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlatformSetting(
      id: serializer.fromJson<int>(json['id']),
      countryCode: serializer.fromJson<String>(json['countryCode']),
      name: serializer.fromJson<String>(json['name']),
      modality: serializer.fromJson<String>(json['modality']),
      feeType: serializer.fromJson<String>(json['feeType']),
      rate: serializer.fromJson<double>(json['rate']),
      fixedMinor: serializer.fromJson<int>(json['fixedMinor']),
      confirmed: serializer.fromJson<bool>(json['confirmed']),
      enabled: serializer.fromJson<bool>(json['enabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'countryCode': serializer.toJson<String>(countryCode),
      'name': serializer.toJson<String>(name),
      'modality': serializer.toJson<String>(modality),
      'feeType': serializer.toJson<String>(feeType),
      'rate': serializer.toJson<double>(rate),
      'fixedMinor': serializer.toJson<int>(fixedMinor),
      'confirmed': serializer.toJson<bool>(confirmed),
      'enabled': serializer.toJson<bool>(enabled),
    };
  }

  PlatformSetting copyWith({
    int? id,
    String? countryCode,
    String? name,
    String? modality,
    String? feeType,
    double? rate,
    int? fixedMinor,
    bool? confirmed,
    bool? enabled,
  }) => PlatformSetting(
    id: id ?? this.id,
    countryCode: countryCode ?? this.countryCode,
    name: name ?? this.name,
    modality: modality ?? this.modality,
    feeType: feeType ?? this.feeType,
    rate: rate ?? this.rate,
    fixedMinor: fixedMinor ?? this.fixedMinor,
    confirmed: confirmed ?? this.confirmed,
    enabled: enabled ?? this.enabled,
  );
  PlatformSetting copyWithCompanion(PlatformSettingsCompanion data) {
    return PlatformSetting(
      id: data.id.present ? data.id.value : this.id,
      countryCode: data.countryCode.present
          ? data.countryCode.value
          : this.countryCode,
      name: data.name.present ? data.name.value : this.name,
      modality: data.modality.present ? data.modality.value : this.modality,
      feeType: data.feeType.present ? data.feeType.value : this.feeType,
      rate: data.rate.present ? data.rate.value : this.rate,
      fixedMinor: data.fixedMinor.present
          ? data.fixedMinor.value
          : this.fixedMinor,
      confirmed: data.confirmed.present ? data.confirmed.value : this.confirmed,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlatformSetting(')
          ..write('id: $id, ')
          ..write('countryCode: $countryCode, ')
          ..write('name: $name, ')
          ..write('modality: $modality, ')
          ..write('feeType: $feeType, ')
          ..write('rate: $rate, ')
          ..write('fixedMinor: $fixedMinor, ')
          ..write('confirmed: $confirmed, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    countryCode,
    name,
    modality,
    feeType,
    rate,
    fixedMinor,
    confirmed,
    enabled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlatformSetting &&
          other.id == this.id &&
          other.countryCode == this.countryCode &&
          other.name == this.name &&
          other.modality == this.modality &&
          other.feeType == this.feeType &&
          other.rate == this.rate &&
          other.fixedMinor == this.fixedMinor &&
          other.confirmed == this.confirmed &&
          other.enabled == this.enabled);
}

class PlatformSettingsCompanion extends UpdateCompanion<PlatformSetting> {
  final Value<int> id;
  final Value<String> countryCode;
  final Value<String> name;
  final Value<String> modality;
  final Value<String> feeType;
  final Value<double> rate;
  final Value<int> fixedMinor;
  final Value<bool> confirmed;
  final Value<bool> enabled;
  const PlatformSettingsCompanion({
    this.id = const Value.absent(),
    this.countryCode = const Value.absent(),
    this.name = const Value.absent(),
    this.modality = const Value.absent(),
    this.feeType = const Value.absent(),
    this.rate = const Value.absent(),
    this.fixedMinor = const Value.absent(),
    this.confirmed = const Value.absent(),
    this.enabled = const Value.absent(),
  });
  PlatformSettingsCompanion.insert({
    this.id = const Value.absent(),
    required String countryCode,
    required String name,
    required String modality,
    this.feeType = const Value.absent(),
    this.rate = const Value.absent(),
    this.fixedMinor = const Value.absent(),
    this.confirmed = const Value.absent(),
    this.enabled = const Value.absent(),
  }) : countryCode = Value(countryCode),
       name = Value(name),
       modality = Value(modality);
  static Insertable<PlatformSetting> custom({
    Expression<int>? id,
    Expression<String>? countryCode,
    Expression<String>? name,
    Expression<String>? modality,
    Expression<String>? feeType,
    Expression<double>? rate,
    Expression<int>? fixedMinor,
    Expression<bool>? confirmed,
    Expression<bool>? enabled,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (countryCode != null) 'country_code': countryCode,
      if (name != null) 'name': name,
      if (modality != null) 'modality': modality,
      if (feeType != null) 'fee_type': feeType,
      if (rate != null) 'rate': rate,
      if (fixedMinor != null) 'fixed_minor': fixedMinor,
      if (confirmed != null) 'confirmed': confirmed,
      if (enabled != null) 'enabled': enabled,
    });
  }

  PlatformSettingsCompanion copyWith({
    Value<int>? id,
    Value<String>? countryCode,
    Value<String>? name,
    Value<String>? modality,
    Value<String>? feeType,
    Value<double>? rate,
    Value<int>? fixedMinor,
    Value<bool>? confirmed,
    Value<bool>? enabled,
  }) {
    return PlatformSettingsCompanion(
      id: id ?? this.id,
      countryCode: countryCode ?? this.countryCode,
      name: name ?? this.name,
      modality: modality ?? this.modality,
      feeType: feeType ?? this.feeType,
      rate: rate ?? this.rate,
      fixedMinor: fixedMinor ?? this.fixedMinor,
      confirmed: confirmed ?? this.confirmed,
      enabled: enabled ?? this.enabled,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (countryCode.present) {
      map['country_code'] = Variable<String>(countryCode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (modality.present) {
      map['modality'] = Variable<String>(modality.value);
    }
    if (feeType.present) {
      map['fee_type'] = Variable<String>(feeType.value);
    }
    if (rate.present) {
      map['rate'] = Variable<double>(rate.value);
    }
    if (fixedMinor.present) {
      map['fixed_minor'] = Variable<int>(fixedMinor.value);
    }
    if (confirmed.present) {
      map['confirmed'] = Variable<bool>(confirmed.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlatformSettingsCompanion(')
          ..write('id: $id, ')
          ..write('countryCode: $countryCode, ')
          ..write('name: $name, ')
          ..write('modality: $modality, ')
          ..write('feeType: $feeType, ')
          ..write('rate: $rate, ')
          ..write('fixedMinor: $fixedMinor, ')
          ..write('confirmed: $confirmed, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }
}

class $DriverSettingsTable extends DriverSettings
    with TableInfo<$DriverSettingsTable, DriverSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DriverSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _countryCodeMeta = const VerificationMeta(
    'countryCode',
  );
  @override
  late final GeneratedColumn<String> countryCode = GeneratedColumn<String>(
    'country_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fuelUnitMeta = const VerificationMeta(
    'fuelUnit',
  );
  @override
  late final GeneratedColumn<String> fuelUnit = GeneratedColumn<String>(
    'fuel_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, countryCode, currency, fuelUnit];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'driver_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<DriverSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('country_code')) {
      context.handle(
        _countryCodeMeta,
        countryCode.isAcceptableOrUnknown(
          data['country_code']!,
          _countryCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_countryCodeMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    if (data.containsKey('fuel_unit')) {
      context.handle(
        _fuelUnitMeta,
        fuelUnit.isAcceptableOrUnknown(data['fuel_unit']!, _fuelUnitMeta),
      );
    } else if (isInserting) {
      context.missing(_fuelUnitMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DriverSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DriverSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      countryCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country_code'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      fuelUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fuel_unit'],
      )!,
    );
  }

  @override
  $DriverSettingsTable createAlias(String alias) {
    return $DriverSettingsTable(attachedDatabase, alias);
  }
}

class DriverSetting extends DataClass implements Insertable<DriverSetting> {
  final int id;
  final String countryCode;
  final String currency;
  final String fuelUnit;
  const DriverSetting({
    required this.id,
    required this.countryCode,
    required this.currency,
    required this.fuelUnit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['country_code'] = Variable<String>(countryCode);
    map['currency'] = Variable<String>(currency);
    map['fuel_unit'] = Variable<String>(fuelUnit);
    return map;
  }

  DriverSettingsCompanion toCompanion(bool nullToAbsent) {
    return DriverSettingsCompanion(
      id: Value(id),
      countryCode: Value(countryCode),
      currency: Value(currency),
      fuelUnit: Value(fuelUnit),
    );
  }

  factory DriverSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DriverSetting(
      id: serializer.fromJson<int>(json['id']),
      countryCode: serializer.fromJson<String>(json['countryCode']),
      currency: serializer.fromJson<String>(json['currency']),
      fuelUnit: serializer.fromJson<String>(json['fuelUnit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'countryCode': serializer.toJson<String>(countryCode),
      'currency': serializer.toJson<String>(currency),
      'fuelUnit': serializer.toJson<String>(fuelUnit),
    };
  }

  DriverSetting copyWith({
    int? id,
    String? countryCode,
    String? currency,
    String? fuelUnit,
  }) => DriverSetting(
    id: id ?? this.id,
    countryCode: countryCode ?? this.countryCode,
    currency: currency ?? this.currency,
    fuelUnit: fuelUnit ?? this.fuelUnit,
  );
  DriverSetting copyWithCompanion(DriverSettingsCompanion data) {
    return DriverSetting(
      id: data.id.present ? data.id.value : this.id,
      countryCode: data.countryCode.present
          ? data.countryCode.value
          : this.countryCode,
      currency: data.currency.present ? data.currency.value : this.currency,
      fuelUnit: data.fuelUnit.present ? data.fuelUnit.value : this.fuelUnit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DriverSetting(')
          ..write('id: $id, ')
          ..write('countryCode: $countryCode, ')
          ..write('currency: $currency, ')
          ..write('fuelUnit: $fuelUnit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, countryCode, currency, fuelUnit);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DriverSetting &&
          other.id == this.id &&
          other.countryCode == this.countryCode &&
          other.currency == this.currency &&
          other.fuelUnit == this.fuelUnit);
}

class DriverSettingsCompanion extends UpdateCompanion<DriverSetting> {
  final Value<int> id;
  final Value<String> countryCode;
  final Value<String> currency;
  final Value<String> fuelUnit;
  const DriverSettingsCompanion({
    this.id = const Value.absent(),
    this.countryCode = const Value.absent(),
    this.currency = const Value.absent(),
    this.fuelUnit = const Value.absent(),
  });
  DriverSettingsCompanion.insert({
    this.id = const Value.absent(),
    required String countryCode,
    required String currency,
    required String fuelUnit,
  }) : countryCode = Value(countryCode),
       currency = Value(currency),
       fuelUnit = Value(fuelUnit);
  static Insertable<DriverSetting> custom({
    Expression<int>? id,
    Expression<String>? countryCode,
    Expression<String>? currency,
    Expression<String>? fuelUnit,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (countryCode != null) 'country_code': countryCode,
      if (currency != null) 'currency': currency,
      if (fuelUnit != null) 'fuel_unit': fuelUnit,
    });
  }

  DriverSettingsCompanion copyWith({
    Value<int>? id,
    Value<String>? countryCode,
    Value<String>? currency,
    Value<String>? fuelUnit,
  }) {
    return DriverSettingsCompanion(
      id: id ?? this.id,
      countryCode: countryCode ?? this.countryCode,
      currency: currency ?? this.currency,
      fuelUnit: fuelUnit ?? this.fuelUnit,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (countryCode.present) {
      map['country_code'] = Variable<String>(countryCode.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (fuelUnit.present) {
      map['fuel_unit'] = Variable<String>(fuelUnit.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DriverSettingsCompanion(')
          ..write('id: $id, ')
          ..write('countryCode: $countryCode, ')
          ..write('currency: $currency, ')
          ..write('fuelUnit: $fuelUnit')
          ..write(')'))
        .toString();
  }
}

abstract class _$NovaDatabase extends GeneratedDatabase {
  _$NovaDatabase(QueryExecutor e) : super(e);
  $NovaDatabaseManager get managers => $NovaDatabaseManager(this);
  late final $MoneyEntriesTable moneyEntries = $MoneyEntriesTable(this);
  late final $VehiclesTable vehicles = $VehiclesTable(this);
  late final $MaintenanceRecordsTable maintenanceRecords =
      $MaintenanceRecordsTable(this);
  late final $ShiftsTable shifts = $ShiftsTable(this);
  late final $GoalsTable goals = $GoalsTable(this);
  late final $PlatformSettingsTable platformSettings = $PlatformSettingsTable(
    this,
  );
  late final $DriverSettingsTable driverSettings = $DriverSettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    moneyEntries,
    vehicles,
    maintenanceRecords,
    shifts,
    goals,
    platformSettings,
    driverSettings,
  ];
}

typedef $$MoneyEntriesTableCreateCompanionBuilder =
    MoneyEntriesCompanion Function({
      Value<int> id,
      required String kind,
      required String category,
      Value<String> platform,
      required int amount,
      Value<int> amountMinor,
      Value<int> commission,
      Value<int> serviceFeeMinor,
      Value<int> grossMinor,
      Value<int> taxMinor,
      Value<int> withholdingMinor,
      Value<String> modality,
      Value<String> commissionBasis,
      Value<double> distanceKm,
      Value<double> fuelLiters,
      Value<int?> odometerAt,
      Value<int> durationMinutes,
      Value<DateTime> occurredAt,
    });
typedef $$MoneyEntriesTableUpdateCompanionBuilder =
    MoneyEntriesCompanion Function({
      Value<int> id,
      Value<String> kind,
      Value<String> category,
      Value<String> platform,
      Value<int> amount,
      Value<int> amountMinor,
      Value<int> commission,
      Value<int> serviceFeeMinor,
      Value<int> grossMinor,
      Value<int> taxMinor,
      Value<int> withholdingMinor,
      Value<String> modality,
      Value<String> commissionBasis,
      Value<double> distanceKm,
      Value<double> fuelLiters,
      Value<int?> odometerAt,
      Value<int> durationMinutes,
      Value<DateTime> occurredAt,
    });

class $$MoneyEntriesTableFilterComposer
    extends Composer<_$NovaDatabase, $MoneyEntriesTable> {
  $$MoneyEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get platform => $composableBuilder(
    column: $table.platform,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get commission => $composableBuilder(
    column: $table.commission,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serviceFeeMinor => $composableBuilder(
    column: $table.serviceFeeMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get grossMinor => $composableBuilder(
    column: $table.grossMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get taxMinor => $composableBuilder(
    column: $table.taxMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get withholdingMinor => $composableBuilder(
    column: $table.withholdingMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modality => $composableBuilder(
    column: $table.modality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commissionBasis => $composableBuilder(
    column: $table.commissionBasis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceKm => $composableBuilder(
    column: $table.distanceKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fuelLiters => $composableBuilder(
    column: $table.fuelLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get odometerAt => $composableBuilder(
    column: $table.odometerAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MoneyEntriesTableOrderingComposer
    extends Composer<_$NovaDatabase, $MoneyEntriesTable> {
  $$MoneyEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get platform => $composableBuilder(
    column: $table.platform,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get commission => $composableBuilder(
    column: $table.commission,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serviceFeeMinor => $composableBuilder(
    column: $table.serviceFeeMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get grossMinor => $composableBuilder(
    column: $table.grossMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get taxMinor => $composableBuilder(
    column: $table.taxMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get withholdingMinor => $composableBuilder(
    column: $table.withholdingMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modality => $composableBuilder(
    column: $table.modality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commissionBasis => $composableBuilder(
    column: $table.commissionBasis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceKm => $composableBuilder(
    column: $table.distanceKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fuelLiters => $composableBuilder(
    column: $table.fuelLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get odometerAt => $composableBuilder(
    column: $table.odometerAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MoneyEntriesTableAnnotationComposer
    extends Composer<_$NovaDatabase, $MoneyEntriesTable> {
  $$MoneyEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get platform =>
      $composableBuilder(column: $table.platform, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get commission => $composableBuilder(
    column: $table.commission,
    builder: (column) => column,
  );

  GeneratedColumn<int> get serviceFeeMinor => $composableBuilder(
    column: $table.serviceFeeMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get grossMinor => $composableBuilder(
    column: $table.grossMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get taxMinor =>
      $composableBuilder(column: $table.taxMinor, builder: (column) => column);

  GeneratedColumn<int> get withholdingMinor => $composableBuilder(
    column: $table.withholdingMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get modality =>
      $composableBuilder(column: $table.modality, builder: (column) => column);

  GeneratedColumn<String> get commissionBasis => $composableBuilder(
    column: $table.commissionBasis,
    builder: (column) => column,
  );

  GeneratedColumn<double> get distanceKm => $composableBuilder(
    column: $table.distanceKm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fuelLiters => $composableBuilder(
    column: $table.fuelLiters,
    builder: (column) => column,
  );

  GeneratedColumn<int> get odometerAt => $composableBuilder(
    column: $table.odometerAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );
}

class $$MoneyEntriesTableTableManager
    extends
        RootTableManager<
          _$NovaDatabase,
          $MoneyEntriesTable,
          MoneyEntry,
          $$MoneyEntriesTableFilterComposer,
          $$MoneyEntriesTableOrderingComposer,
          $$MoneyEntriesTableAnnotationComposer,
          $$MoneyEntriesTableCreateCompanionBuilder,
          $$MoneyEntriesTableUpdateCompanionBuilder,
          (
            MoneyEntry,
            BaseReferences<_$NovaDatabase, $MoneyEntriesTable, MoneyEntry>,
          ),
          MoneyEntry,
          PrefetchHooks Function()
        > {
  $$MoneyEntriesTableTableManager(_$NovaDatabase db, $MoneyEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MoneyEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MoneyEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MoneyEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> platform = const Value.absent(),
                Value<int> amount = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<int> commission = const Value.absent(),
                Value<int> serviceFeeMinor = const Value.absent(),
                Value<int> grossMinor = const Value.absent(),
                Value<int> taxMinor = const Value.absent(),
                Value<int> withholdingMinor = const Value.absent(),
                Value<String> modality = const Value.absent(),
                Value<String> commissionBasis = const Value.absent(),
                Value<double> distanceKm = const Value.absent(),
                Value<double> fuelLiters = const Value.absent(),
                Value<int?> odometerAt = const Value.absent(),
                Value<int> durationMinutes = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
              }) => MoneyEntriesCompanion(
                id: id,
                kind: kind,
                category: category,
                platform: platform,
                amount: amount,
                amountMinor: amountMinor,
                commission: commission,
                serviceFeeMinor: serviceFeeMinor,
                grossMinor: grossMinor,
                taxMinor: taxMinor,
                withholdingMinor: withholdingMinor,
                modality: modality,
                commissionBasis: commissionBasis,
                distanceKm: distanceKm,
                fuelLiters: fuelLiters,
                odometerAt: odometerAt,
                durationMinutes: durationMinutes,
                occurredAt: occurredAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String kind,
                required String category,
                Value<String> platform = const Value.absent(),
                required int amount,
                Value<int> amountMinor = const Value.absent(),
                Value<int> commission = const Value.absent(),
                Value<int> serviceFeeMinor = const Value.absent(),
                Value<int> grossMinor = const Value.absent(),
                Value<int> taxMinor = const Value.absent(),
                Value<int> withholdingMinor = const Value.absent(),
                Value<String> modality = const Value.absent(),
                Value<String> commissionBasis = const Value.absent(),
                Value<double> distanceKm = const Value.absent(),
                Value<double> fuelLiters = const Value.absent(),
                Value<int?> odometerAt = const Value.absent(),
                Value<int> durationMinutes = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
              }) => MoneyEntriesCompanion.insert(
                id: id,
                kind: kind,
                category: category,
                platform: platform,
                amount: amount,
                amountMinor: amountMinor,
                commission: commission,
                serviceFeeMinor: serviceFeeMinor,
                grossMinor: grossMinor,
                taxMinor: taxMinor,
                withholdingMinor: withholdingMinor,
                modality: modality,
                commissionBasis: commissionBasis,
                distanceKm: distanceKm,
                fuelLiters: fuelLiters,
                odometerAt: odometerAt,
                durationMinutes: durationMinutes,
                occurredAt: occurredAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MoneyEntriesTable, MoneyEntry>(table),
                  BaseReferences<
                    _$NovaDatabase,
                    $MoneyEntriesTable,
                    MoneyEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MoneyEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$NovaDatabase,
      $MoneyEntriesTable,
      MoneyEntry,
      $$MoneyEntriesTableFilterComposer,
      $$MoneyEntriesTableOrderingComposer,
      $$MoneyEntriesTableAnnotationComposer,
      $$MoneyEntriesTableCreateCompanionBuilder,
      $$MoneyEntriesTableUpdateCompanionBuilder,
      (
        MoneyEntry,
        BaseReferences<_$NovaDatabase, $MoneyEntriesTable, MoneyEntry>,
      ),
      MoneyEntry,
      PrefetchHooks Function()
    >;
typedef $$VehiclesTableCreateCompanionBuilder = VehiclesCompanion Function({
  Value<int> id,
  required String brand,
  required String model,
  required int year,
  Value<String> type,
  Value<String> fuelType,
  Value<int> odometer,
  Value<String?> imagePath,
});
typedef $$VehiclesTableUpdateCompanionBuilder = VehiclesCompanion Function({
  Value<int> id,
  Value<String> brand,
  Value<String> model,
  Value<int> year,
  Value<String> type,
  Value<String> fuelType,
  Value<int> odometer,
  Value<String?> imagePath,
});

class $$VehiclesTableFilterComposer
    extends Composer<_$NovaDatabase, $VehiclesTable> {
  $$VehiclesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fuelType => $composableBuilder(
    column: $table.fuelType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get odometer => $composableBuilder(
    column: $table.odometer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VehiclesTableOrderingComposer
    extends Composer<_$NovaDatabase, $VehiclesTable> {
  $$VehiclesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fuelType => $composableBuilder(
    column: $table.fuelType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get odometer => $composableBuilder(
    column: $table.odometer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VehiclesTableAnnotationComposer
    extends Composer<_$NovaDatabase, $VehiclesTable> {
  $$VehiclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get fuelType =>
      $composableBuilder(column: $table.fuelType, builder: (column) => column);

  GeneratedColumn<int> get odometer =>
      $composableBuilder(column: $table.odometer, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);
}

class $$VehiclesTableTableManager
    extends
        RootTableManager<
          _$NovaDatabase,
          $VehiclesTable,
          Vehicle,
          $$VehiclesTableFilterComposer,
          $$VehiclesTableOrderingComposer,
          $$VehiclesTableAnnotationComposer,
          $$VehiclesTableCreateCompanionBuilder,
          $$VehiclesTableUpdateCompanionBuilder,
          (Vehicle, BaseReferences<_$NovaDatabase, $VehiclesTable, Vehicle>),
          Vehicle,
          PrefetchHooks Function()
        > {
  $$VehiclesTableTableManager(_$NovaDatabase db, $VehiclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehiclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehiclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehiclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> brand = const Value.absent(),
                Value<String> model = const Value.absent(),
                Value<int> year = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> fuelType = const Value.absent(),
                Value<int> odometer = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
              }) => VehiclesCompanion(
                id: id,
                brand: brand,
                model: model,
                year: year,
                type: type,
                fuelType: fuelType,
                odometer: odometer,
                imagePath: imagePath,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String brand,
                required String model,
                required int year,
                Value<String> type = const Value.absent(),
                Value<String> fuelType = const Value.absent(),
                Value<int> odometer = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
              }) => VehiclesCompanion.insert(
                id: id,
                brand: brand,
                model: model,
                year: year,
                type: type,
                fuelType: fuelType,
                odometer: odometer,
                imagePath: imagePath,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VehiclesTable, Vehicle>(table),
                  BaseReferences<_$NovaDatabase, $VehiclesTable, Vehicle>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VehiclesTableProcessedTableManager =
    ProcessedTableManager<
      _$NovaDatabase,
      $VehiclesTable,
      Vehicle,
      $$VehiclesTableFilterComposer,
      $$VehiclesTableOrderingComposer,
      $$VehiclesTableAnnotationComposer,
      $$VehiclesTableCreateCompanionBuilder,
      $$VehiclesTableUpdateCompanionBuilder,
      (Vehicle, BaseReferences<_$NovaDatabase, $VehiclesTable, Vehicle>),
      Vehicle,
      PrefetchHooks Function()
    >;
typedef $$MaintenanceRecordsTableCreateCompanionBuilder =
    MaintenanceRecordsCompanion Function({
      Value<int> id,
      required String kind,
      required String title,
      Value<String> description,
      Value<DateTime?> dueAt,
      Value<int?> dueOdometer,
      Value<DateTime?> completedAt,
      Value<int?> odometer,
      Value<int?> cost,
    });
typedef $$MaintenanceRecordsTableUpdateCompanionBuilder =
    MaintenanceRecordsCompanion Function({
      Value<int> id,
      Value<String> kind,
      Value<String> title,
      Value<String> description,
      Value<DateTime?> dueAt,
      Value<int?> dueOdometer,
      Value<DateTime?> completedAt,
      Value<int?> odometer,
      Value<int?> cost,
    });

class $$MaintenanceRecordsTableFilterComposer
    extends Composer<_$NovaDatabase, $MaintenanceRecordsTable> {
  $$MaintenanceRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dueOdometer => $composableBuilder(
    column: $table.dueOdometer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get odometer => $composableBuilder(
    column: $table.odometer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MaintenanceRecordsTableOrderingComposer
    extends Composer<_$NovaDatabase, $MaintenanceRecordsTable> {
  $$MaintenanceRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dueOdometer => $composableBuilder(
    column: $table.dueOdometer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get odometer => $composableBuilder(
    column: $table.odometer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MaintenanceRecordsTableAnnotationComposer
    extends Composer<_$NovaDatabase, $MaintenanceRecordsTable> {
  $$MaintenanceRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<int> get dueOdometer => $composableBuilder(
    column: $table.dueOdometer,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get odometer =>
      $composableBuilder(column: $table.odometer, builder: (column) => column);

  GeneratedColumn<int> get cost =>
      $composableBuilder(column: $table.cost, builder: (column) => column);
}

class $$MaintenanceRecordsTableTableManager
    extends
        RootTableManager<
          _$NovaDatabase,
          $MaintenanceRecordsTable,
          MaintenanceRecord,
          $$MaintenanceRecordsTableFilterComposer,
          $$MaintenanceRecordsTableOrderingComposer,
          $$MaintenanceRecordsTableAnnotationComposer,
          $$MaintenanceRecordsTableCreateCompanionBuilder,
          $$MaintenanceRecordsTableUpdateCompanionBuilder,
          (
            MaintenanceRecord,
            BaseReferences<
              _$NovaDatabase,
              $MaintenanceRecordsTable,
              MaintenanceRecord
            >,
          ),
          MaintenanceRecord,
          PrefetchHooks Function()
        > {
  $$MaintenanceRecordsTableTableManager(
    _$NovaDatabase db,
    $MaintenanceRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MaintenanceRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MaintenanceRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MaintenanceRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<DateTime?> dueAt = const Value.absent(),
                Value<int?> dueOdometer = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int?> odometer = const Value.absent(),
                Value<int?> cost = const Value.absent(),
              }) => MaintenanceRecordsCompanion(
                id: id,
                kind: kind,
                title: title,
                description: description,
                dueAt: dueAt,
                dueOdometer: dueOdometer,
                completedAt: completedAt,
                odometer: odometer,
                cost: cost,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String kind,
                required String title,
                Value<String> description = const Value.absent(),
                Value<DateTime?> dueAt = const Value.absent(),
                Value<int?> dueOdometer = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int?> odometer = const Value.absent(),
                Value<int?> cost = const Value.absent(),
              }) => MaintenanceRecordsCompanion.insert(
                id: id,
                kind: kind,
                title: title,
                description: description,
                dueAt: dueAt,
                dueOdometer: dueOdometer,
                completedAt: completedAt,
                odometer: odometer,
                cost: cost,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MaintenanceRecordsTable, MaintenanceRecord>(
                    table,
                  ),
                  BaseReferences<
                    _$NovaDatabase,
                    $MaintenanceRecordsTable,
                    MaintenanceRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MaintenanceRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$NovaDatabase,
      $MaintenanceRecordsTable,
      MaintenanceRecord,
      $$MaintenanceRecordsTableFilterComposer,
      $$MaintenanceRecordsTableOrderingComposer,
      $$MaintenanceRecordsTableAnnotationComposer,
      $$MaintenanceRecordsTableCreateCompanionBuilder,
      $$MaintenanceRecordsTableUpdateCompanionBuilder,
      (
        MaintenanceRecord,
        BaseReferences<
          _$NovaDatabase,
          $MaintenanceRecordsTable,
          MaintenanceRecord
        >,
      ),
      MaintenanceRecord,
      PrefetchHooks Function()
    >;
typedef $$ShiftsTableCreateCompanionBuilder = ShiftsCompanion Function({
  Value<int> id,
  required DateTime startedAt,
  Value<DateTime?> endedAt,
  Value<DateTime?> pausedAt,
  Value<int> pausedSeconds,
  Value<String> status,
  Value<int> dailyGoal,
});
typedef $$ShiftsTableUpdateCompanionBuilder = ShiftsCompanion Function({
  Value<int> id,
  Value<DateTime> startedAt,
  Value<DateTime?> endedAt,
  Value<DateTime?> pausedAt,
  Value<int> pausedSeconds,
  Value<String> status,
  Value<int> dailyGoal,
});

class $$ShiftsTableFilterComposer
    extends Composer<_$NovaDatabase, $ShiftsTable> {
  $$ShiftsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pausedAt => $composableBuilder(
    column: $table.pausedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pausedSeconds => $composableBuilder(
    column: $table.pausedSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyGoal => $composableBuilder(
    column: $table.dailyGoal,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ShiftsTableOrderingComposer
    extends Composer<_$NovaDatabase, $ShiftsTable> {
  $$ShiftsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pausedAt => $composableBuilder(
    column: $table.pausedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pausedSeconds => $composableBuilder(
    column: $table.pausedSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyGoal => $composableBuilder(
    column: $table.dailyGoal,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ShiftsTableAnnotationComposer
    extends Composer<_$NovaDatabase, $ShiftsTable> {
  $$ShiftsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get pausedAt =>
      $composableBuilder(column: $table.pausedAt, builder: (column) => column);

  GeneratedColumn<int> get pausedSeconds => $composableBuilder(
    column: $table.pausedSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get dailyGoal =>
      $composableBuilder(column: $table.dailyGoal, builder: (column) => column);
}

class $$ShiftsTableTableManager
    extends
        RootTableManager<
          _$NovaDatabase,
          $ShiftsTable,
          Shift,
          $$ShiftsTableFilterComposer,
          $$ShiftsTableOrderingComposer,
          $$ShiftsTableAnnotationComposer,
          $$ShiftsTableCreateCompanionBuilder,
          $$ShiftsTableUpdateCompanionBuilder,
          (Shift, BaseReferences<_$NovaDatabase, $ShiftsTable, Shift>),
          Shift,
          PrefetchHooks Function()
        > {
  $$ShiftsTableTableManager(_$NovaDatabase db, $ShiftsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShiftsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShiftsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShiftsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<DateTime?> pausedAt = const Value.absent(),
                Value<int> pausedSeconds = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> dailyGoal = const Value.absent(),
              }) => ShiftsCompanion(
                id: id,
                startedAt: startedAt,
                endedAt: endedAt,
                pausedAt: pausedAt,
                pausedSeconds: pausedSeconds,
                status: status,
                dailyGoal: dailyGoal,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<DateTime?> pausedAt = const Value.absent(),
                Value<int> pausedSeconds = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> dailyGoal = const Value.absent(),
              }) => ShiftsCompanion.insert(
                id: id,
                startedAt: startedAt,
                endedAt: endedAt,
                pausedAt: pausedAt,
                pausedSeconds: pausedSeconds,
                status: status,
                dailyGoal: dailyGoal,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ShiftsTable, Shift>(table),
                  BaseReferences<_$NovaDatabase, $ShiftsTable, Shift>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ShiftsTableProcessedTableManager =
    ProcessedTableManager<
      _$NovaDatabase,
      $ShiftsTable,
      Shift,
      $$ShiftsTableFilterComposer,
      $$ShiftsTableOrderingComposer,
      $$ShiftsTableAnnotationComposer,
      $$ShiftsTableCreateCompanionBuilder,
      $$ShiftsTableUpdateCompanionBuilder,
      (Shift, BaseReferences<_$NovaDatabase, $ShiftsTable, Shift>),
      Shift,
      PrefetchHooks Function()
    >;
typedef $$GoalsTableCreateCompanionBuilder = GoalsCompanion Function({
  Value<int> id,
  required String title,
  required int target,
  Value<int> saved,
  Value<DateTime?> dueAt,
});
typedef $$GoalsTableUpdateCompanionBuilder = GoalsCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<int> target,
  Value<int> saved,
  Value<DateTime?> dueAt,
});

class $$GoalsTableFilterComposer extends Composer<_$NovaDatabase, $GoalsTable> {
  $$GoalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get saved => $composableBuilder(
    column: $table.saved,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GoalsTableOrderingComposer
    extends Composer<_$NovaDatabase, $GoalsTable> {
  $$GoalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get saved => $composableBuilder(
    column: $table.saved,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GoalsTableAnnotationComposer
    extends Composer<_$NovaDatabase, $GoalsTable> {
  $$GoalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get target =>
      $composableBuilder(column: $table.target, builder: (column) => column);

  GeneratedColumn<int> get saved =>
      $composableBuilder(column: $table.saved, builder: (column) => column);

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);
}

class $$GoalsTableTableManager
    extends
        RootTableManager<
          _$NovaDatabase,
          $GoalsTable,
          Goal,
          $$GoalsTableFilterComposer,
          $$GoalsTableOrderingComposer,
          $$GoalsTableAnnotationComposer,
          $$GoalsTableCreateCompanionBuilder,
          $$GoalsTableUpdateCompanionBuilder,
          (Goal, BaseReferences<_$NovaDatabase, $GoalsTable, Goal>),
          Goal,
          PrefetchHooks Function()
        > {
  $$GoalsTableTableManager(_$NovaDatabase db, $GoalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GoalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GoalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GoalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> target = const Value.absent(),
                Value<int> saved = const Value.absent(),
                Value<DateTime?> dueAt = const Value.absent(),
              }) => GoalsCompanion(
                id: id,
                title: title,
                target: target,
                saved: saved,
                dueAt: dueAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required int target,
                Value<int> saved = const Value.absent(),
                Value<DateTime?> dueAt = const Value.absent(),
              }) => GoalsCompanion.insert(
                id: id,
                title: title,
                target: target,
                saved: saved,
                dueAt: dueAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GoalsTable, Goal>(table),
                  BaseReferences<_$NovaDatabase, $GoalsTable, Goal>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GoalsTableProcessedTableManager =
    ProcessedTableManager<
      _$NovaDatabase,
      $GoalsTable,
      Goal,
      $$GoalsTableFilterComposer,
      $$GoalsTableOrderingComposer,
      $$GoalsTableAnnotationComposer,
      $$GoalsTableCreateCompanionBuilder,
      $$GoalsTableUpdateCompanionBuilder,
      (Goal, BaseReferences<_$NovaDatabase, $GoalsTable, Goal>),
      Goal,
      PrefetchHooks Function()
    >;
typedef $$PlatformSettingsTableCreateCompanionBuilder =
    PlatformSettingsCompanion Function({
      Value<int> id,
      required String countryCode,
      required String name,
      required String modality,
      Value<String> feeType,
      Value<double> rate,
      Value<int> fixedMinor,
      Value<bool> confirmed,
      Value<bool> enabled,
    });
typedef $$PlatformSettingsTableUpdateCompanionBuilder =
    PlatformSettingsCompanion Function({
      Value<int> id,
      Value<String> countryCode,
      Value<String> name,
      Value<String> modality,
      Value<String> feeType,
      Value<double> rate,
      Value<int> fixedMinor,
      Value<bool> confirmed,
      Value<bool> enabled,
    });

class $$PlatformSettingsTableFilterComposer
    extends Composer<_$NovaDatabase, $PlatformSettingsTable> {
  $$PlatformSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modality => $composableBuilder(
    column: $table.modality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get feeType => $composableBuilder(
    column: $table.feeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rate => $composableBuilder(
    column: $table.rate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fixedMinor => $composableBuilder(
    column: $table.fixedMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get confirmed => $composableBuilder(
    column: $table.confirmed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlatformSettingsTableOrderingComposer
    extends Composer<_$NovaDatabase, $PlatformSettingsTable> {
  $$PlatformSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modality => $composableBuilder(
    column: $table.modality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get feeType => $composableBuilder(
    column: $table.feeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rate => $composableBuilder(
    column: $table.rate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fixedMinor => $composableBuilder(
    column: $table.fixedMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get confirmed => $composableBuilder(
    column: $table.confirmed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlatformSettingsTableAnnotationComposer
    extends Composer<_$NovaDatabase, $PlatformSettingsTable> {
  $$PlatformSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get modality =>
      $composableBuilder(column: $table.modality, builder: (column) => column);

  GeneratedColumn<String> get feeType =>
      $composableBuilder(column: $table.feeType, builder: (column) => column);

  GeneratedColumn<double> get rate =>
      $composableBuilder(column: $table.rate, builder: (column) => column);

  GeneratedColumn<int> get fixedMinor => $composableBuilder(
    column: $table.fixedMinor,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get confirmed =>
      $composableBuilder(column: $table.confirmed, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);
}

class $$PlatformSettingsTableTableManager
    extends
        RootTableManager<
          _$NovaDatabase,
          $PlatformSettingsTable,
          PlatformSetting,
          $$PlatformSettingsTableFilterComposer,
          $$PlatformSettingsTableOrderingComposer,
          $$PlatformSettingsTableAnnotationComposer,
          $$PlatformSettingsTableCreateCompanionBuilder,
          $$PlatformSettingsTableUpdateCompanionBuilder,
          (
            PlatformSetting,
            BaseReferences<
              _$NovaDatabase,
              $PlatformSettingsTable,
              PlatformSetting
            >,
          ),
          PlatformSetting,
          PrefetchHooks Function()
        > {
  $$PlatformSettingsTableTableManager(
    _$NovaDatabase db,
    $PlatformSettingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlatformSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlatformSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlatformSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> countryCode = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> modality = const Value.absent(),
                Value<String> feeType = const Value.absent(),
                Value<double> rate = const Value.absent(),
                Value<int> fixedMinor = const Value.absent(),
                Value<bool> confirmed = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
              }) => PlatformSettingsCompanion(
                id: id,
                countryCode: countryCode,
                name: name,
                modality: modality,
                feeType: feeType,
                rate: rate,
                fixedMinor: fixedMinor,
                confirmed: confirmed,
                enabled: enabled,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String countryCode,
                required String name,
                required String modality,
                Value<String> feeType = const Value.absent(),
                Value<double> rate = const Value.absent(),
                Value<int> fixedMinor = const Value.absent(),
                Value<bool> confirmed = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
              }) => PlatformSettingsCompanion.insert(
                id: id,
                countryCode: countryCode,
                name: name,
                modality: modality,
                feeType: feeType,
                rate: rate,
                fixedMinor: fixedMinor,
                confirmed: confirmed,
                enabled: enabled,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlatformSettingsTable, PlatformSetting>(table),
                  BaseReferences<
                    _$NovaDatabase,
                    $PlatformSettingsTable,
                    PlatformSetting
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlatformSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$NovaDatabase,
      $PlatformSettingsTable,
      PlatformSetting,
      $$PlatformSettingsTableFilterComposer,
      $$PlatformSettingsTableOrderingComposer,
      $$PlatformSettingsTableAnnotationComposer,
      $$PlatformSettingsTableCreateCompanionBuilder,
      $$PlatformSettingsTableUpdateCompanionBuilder,
      (
        PlatformSetting,
        BaseReferences<_$NovaDatabase, $PlatformSettingsTable, PlatformSetting>,
      ),
      PlatformSetting,
      PrefetchHooks Function()
    >;
typedef $$DriverSettingsTableCreateCompanionBuilder =
    DriverSettingsCompanion Function({
      Value<int> id,
      required String countryCode,
      required String currency,
      required String fuelUnit,
    });
typedef $$DriverSettingsTableUpdateCompanionBuilder =
    DriverSettingsCompanion Function({
      Value<int> id,
      Value<String> countryCode,
      Value<String> currency,
      Value<String> fuelUnit,
    });

class $$DriverSettingsTableFilterComposer
    extends Composer<_$NovaDatabase, $DriverSettingsTable> {
  $$DriverSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fuelUnit => $composableBuilder(
    column: $table.fuelUnit,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DriverSettingsTableOrderingComposer
    extends Composer<_$NovaDatabase, $DriverSettingsTable> {
  $$DriverSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fuelUnit => $composableBuilder(
    column: $table.fuelUnit,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DriverSettingsTableAnnotationComposer
    extends Composer<_$NovaDatabase, $DriverSettingsTable> {
  $$DriverSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<String> get fuelUnit =>
      $composableBuilder(column: $table.fuelUnit, builder: (column) => column);
}

class $$DriverSettingsTableTableManager
    extends
        RootTableManager<
          _$NovaDatabase,
          $DriverSettingsTable,
          DriverSetting,
          $$DriverSettingsTableFilterComposer,
          $$DriverSettingsTableOrderingComposer,
          $$DriverSettingsTableAnnotationComposer,
          $$DriverSettingsTableCreateCompanionBuilder,
          $$DriverSettingsTableUpdateCompanionBuilder,
          (
            DriverSetting,
            BaseReferences<_$NovaDatabase, $DriverSettingsTable, DriverSetting>,
          ),
          DriverSetting,
          PrefetchHooks Function()
        > {
  $$DriverSettingsTableTableManager(
    _$NovaDatabase db,
    $DriverSettingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DriverSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DriverSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DriverSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> countryCode = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<String> fuelUnit = const Value.absent(),
              }) => DriverSettingsCompanion(
                id: id,
                countryCode: countryCode,
                currency: currency,
                fuelUnit: fuelUnit,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String countryCode,
                required String currency,
                required String fuelUnit,
              }) => DriverSettingsCompanion.insert(
                id: id,
                countryCode: countryCode,
                currency: currency,
                fuelUnit: fuelUnit,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DriverSettingsTable, DriverSetting>(table),
                  BaseReferences<
                    _$NovaDatabase,
                    $DriverSettingsTable,
                    DriverSetting
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DriverSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$NovaDatabase,
      $DriverSettingsTable,
      DriverSetting,
      $$DriverSettingsTableFilterComposer,
      $$DriverSettingsTableOrderingComposer,
      $$DriverSettingsTableAnnotationComposer,
      $$DriverSettingsTableCreateCompanionBuilder,
      $$DriverSettingsTableUpdateCompanionBuilder,
      (
        DriverSetting,
        BaseReferences<_$NovaDatabase, $DriverSettingsTable, DriverSetting>,
      ),
      DriverSetting,
      PrefetchHooks Function()
    >;

class $NovaDatabaseManager {
  final _$NovaDatabase _db;
  $NovaDatabaseManager(this._db);
  $$MoneyEntriesTableTableManager get moneyEntries =>
      $$MoneyEntriesTableTableManager(_db, _db.moneyEntries);
  $$VehiclesTableTableManager get vehicles =>
      $$VehiclesTableTableManager(_db, _db.vehicles);
  $$MaintenanceRecordsTableTableManager get maintenanceRecords =>
      $$MaintenanceRecordsTableTableManager(_db, _db.maintenanceRecords);
  $$ShiftsTableTableManager get shifts =>
      $$ShiftsTableTableManager(_db, _db.shifts);
  $$GoalsTableTableManager get goals =>
      $$GoalsTableTableManager(_db, _db.goals);
  $$PlatformSettingsTableTableManager get platformSettings =>
      $$PlatformSettingsTableTableManager(_db, _db.platformSettings);
  $$DriverSettingsTableTableManager get driverSettings =>
      $$DriverSettingsTableTableManager(_db, _db.driverSettings);
}
