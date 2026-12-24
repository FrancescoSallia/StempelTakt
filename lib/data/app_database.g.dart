// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ShiftRowsTable extends ShiftRows
    with TableInfo<$ShiftRowsTable, ShiftRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShiftRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startAtMeta = const VerificationMeta(
    'startAt',
  );
  @override
  late final GeneratedColumn<DateTime> startAt = GeneratedColumn<DateTime>(
    'start_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endAtMeta = const VerificationMeta('endAt');
  @override
  late final GeneratedColumn<DateTime> endAt = GeneratedColumn<DateTime>(
    'end_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
  static const VerificationMeta _breakSecondsMeta = const VerificationMeta(
    'breakSeconds',
  );
  @override
  late final GeneratedColumn<int> breakSeconds = GeneratedColumn<int>(
    'break_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _payJsonMeta = const VerificationMeta(
    'payJson',
  );
  @override
  late final GeneratedColumn<String> payJson = GeneratedColumn<String>(
    'pay_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _companyMeta = const VerificationMeta(
    'company',
  );
  @override
  late final GeneratedColumn<String> company = GeneratedColumn<String>(
    'company',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _overtimeMinutesMeta = const VerificationMeta(
    'overtimeMinutes',
  );
  @override
  late final GeneratedColumn<int> overtimeMinutes = GeneratedColumn<int>(
    'overtime_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startAt,
    endAt,
    category,
    breakSeconds,
    payJson,
    company,
    note,
    overtimeMinutes,
    source,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shift_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShiftRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('start_at')) {
      context.handle(
        _startAtMeta,
        startAt.isAcceptableOrUnknown(data['start_at']!, _startAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startAtMeta);
    }
    if (data.containsKey('end_at')) {
      context.handle(
        _endAtMeta,
        endAt.isAcceptableOrUnknown(data['end_at']!, _endAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endAtMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('break_seconds')) {
      context.handle(
        _breakSecondsMeta,
        breakSeconds.isAcceptableOrUnknown(
          data['break_seconds']!,
          _breakSecondsMeta,
        ),
      );
    }
    if (data.containsKey('pay_json')) {
      context.handle(
        _payJsonMeta,
        payJson.isAcceptableOrUnknown(data['pay_json']!, _payJsonMeta),
      );
    }
    if (data.containsKey('company')) {
      context.handle(
        _companyMeta,
        company.isAcceptableOrUnknown(data['company']!, _companyMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('overtime_minutes')) {
      context.handle(
        _overtimeMinutesMeta,
        overtimeMinutes.isAcceptableOrUnknown(
          data['overtime_minutes']!,
          _overtimeMinutesMeta,
        ),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ShiftRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShiftRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      startAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_at'],
      )!,
      endAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_at'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      breakSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}break_seconds'],
      )!,
      payJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pay_json'],
      )!,
      company: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      overtimeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}overtime_minutes'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ShiftRowsTable createAlias(String alias) {
    return $ShiftRowsTable(attachedDatabase, alias);
  }
}

class ShiftRow extends DataClass implements Insertable<ShiftRow> {
  final String id;
  final DateTime startAt;
  final DateTime endAt;
  final String category;
  final int breakSeconds;
  final String payJson;
  final String company;
  final String note;
  final int overtimeMinutes;
  final String source;
  final DateTime createdAt;
  const ShiftRow({
    required this.id,
    required this.startAt,
    required this.endAt,
    required this.category,
    required this.breakSeconds,
    required this.payJson,
    required this.company,
    required this.note,
    required this.overtimeMinutes,
    required this.source,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['start_at'] = Variable<DateTime>(startAt);
    map['end_at'] = Variable<DateTime>(endAt);
    map['category'] = Variable<String>(category);
    map['break_seconds'] = Variable<int>(breakSeconds);
    map['pay_json'] = Variable<String>(payJson);
    map['company'] = Variable<String>(company);
    map['note'] = Variable<String>(note);
    map['overtime_minutes'] = Variable<int>(overtimeMinutes);
    map['source'] = Variable<String>(source);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ShiftRowsCompanion toCompanion(bool nullToAbsent) {
    return ShiftRowsCompanion(
      id: Value(id),
      startAt: Value(startAt),
      endAt: Value(endAt),
      category: Value(category),
      breakSeconds: Value(breakSeconds),
      payJson: Value(payJson),
      company: Value(company),
      note: Value(note),
      overtimeMinutes: Value(overtimeMinutes),
      source: Value(source),
      createdAt: Value(createdAt),
    );
  }

  factory ShiftRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShiftRow(
      id: serializer.fromJson<String>(json['id']),
      startAt: serializer.fromJson<DateTime>(json['startAt']),
      endAt: serializer.fromJson<DateTime>(json['endAt']),
      category: serializer.fromJson<String>(json['category']),
      breakSeconds: serializer.fromJson<int>(json['breakSeconds']),
      payJson: serializer.fromJson<String>(json['payJson']),
      company: serializer.fromJson<String>(json['company']),
      note: serializer.fromJson<String>(json['note']),
      overtimeMinutes: serializer.fromJson<int>(json['overtimeMinutes']),
      source: serializer.fromJson<String>(json['source']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'startAt': serializer.toJson<DateTime>(startAt),
      'endAt': serializer.toJson<DateTime>(endAt),
      'category': serializer.toJson<String>(category),
      'breakSeconds': serializer.toJson<int>(breakSeconds),
      'payJson': serializer.toJson<String>(payJson),
      'company': serializer.toJson<String>(company),
      'note': serializer.toJson<String>(note),
      'overtimeMinutes': serializer.toJson<int>(overtimeMinutes),
      'source': serializer.toJson<String>(source),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ShiftRow copyWith({
    String? id,
    DateTime? startAt,
    DateTime? endAt,
    String? category,
    int? breakSeconds,
    String? payJson,
    String? company,
    String? note,
    int? overtimeMinutes,
    String? source,
    DateTime? createdAt,
  }) => ShiftRow(
    id: id ?? this.id,
    startAt: startAt ?? this.startAt,
    endAt: endAt ?? this.endAt,
    category: category ?? this.category,
    breakSeconds: breakSeconds ?? this.breakSeconds,
    payJson: payJson ?? this.payJson,
    company: company ?? this.company,
    note: note ?? this.note,
    overtimeMinutes: overtimeMinutes ?? this.overtimeMinutes,
    source: source ?? this.source,
    createdAt: createdAt ?? this.createdAt,
  );
  ShiftRow copyWithCompanion(ShiftRowsCompanion data) {
    return ShiftRow(
      id: data.id.present ? data.id.value : this.id,
      startAt: data.startAt.present ? data.startAt.value : this.startAt,
      endAt: data.endAt.present ? data.endAt.value : this.endAt,
      category: data.category.present ? data.category.value : this.category,
      breakSeconds: data.breakSeconds.present
          ? data.breakSeconds.value
          : this.breakSeconds,
      payJson: data.payJson.present ? data.payJson.value : this.payJson,
      company: data.company.present ? data.company.value : this.company,
      note: data.note.present ? data.note.value : this.note,
      overtimeMinutes: data.overtimeMinutes.present
          ? data.overtimeMinutes.value
          : this.overtimeMinutes,
      source: data.source.present ? data.source.value : this.source,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShiftRow(')
          ..write('id: $id, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('category: $category, ')
          ..write('breakSeconds: $breakSeconds, ')
          ..write('payJson: $payJson, ')
          ..write('company: $company, ')
          ..write('note: $note, ')
          ..write('overtimeMinutes: $overtimeMinutes, ')
          ..write('source: $source, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    startAt,
    endAt,
    category,
    breakSeconds,
    payJson,
    company,
    note,
    overtimeMinutes,
    source,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShiftRow &&
          other.id == this.id &&
          other.startAt == this.startAt &&
          other.endAt == this.endAt &&
          other.category == this.category &&
          other.breakSeconds == this.breakSeconds &&
          other.payJson == this.payJson &&
          other.company == this.company &&
          other.note == this.note &&
          other.overtimeMinutes == this.overtimeMinutes &&
          other.source == this.source &&
          other.createdAt == this.createdAt);
}

class ShiftRowsCompanion extends UpdateCompanion<ShiftRow> {
  final Value<String> id;
  final Value<DateTime> startAt;
  final Value<DateTime> endAt;
  final Value<String> category;
  final Value<int> breakSeconds;
  final Value<String> payJson;
  final Value<String> company;
  final Value<String> note;
  final Value<int> overtimeMinutes;
  final Value<String> source;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ShiftRowsCompanion({
    this.id = const Value.absent(),
    this.startAt = const Value.absent(),
    this.endAt = const Value.absent(),
    this.category = const Value.absent(),
    this.breakSeconds = const Value.absent(),
    this.payJson = const Value.absent(),
    this.company = const Value.absent(),
    this.note = const Value.absent(),
    this.overtimeMinutes = const Value.absent(),
    this.source = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShiftRowsCompanion.insert({
    required String id,
    required DateTime startAt,
    required DateTime endAt,
    required String category,
    this.breakSeconds = const Value.absent(),
    this.payJson = const Value.absent(),
    this.company = const Value.absent(),
    this.note = const Value.absent(),
    this.overtimeMinutes = const Value.absent(),
    required String source,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       startAt = Value(startAt),
       endAt = Value(endAt),
       category = Value(category),
       source = Value(source),
       createdAt = Value(createdAt);
  static Insertable<ShiftRow> custom({
    Expression<String>? id,
    Expression<DateTime>? startAt,
    Expression<DateTime>? endAt,
    Expression<String>? category,
    Expression<int>? breakSeconds,
    Expression<String>? payJson,
    Expression<String>? company,
    Expression<String>? note,
    Expression<int>? overtimeMinutes,
    Expression<String>? source,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startAt != null) 'start_at': startAt,
      if (endAt != null) 'end_at': endAt,
      if (category != null) 'category': category,
      if (breakSeconds != null) 'break_seconds': breakSeconds,
      if (payJson != null) 'pay_json': payJson,
      if (company != null) 'company': company,
      if (note != null) 'note': note,
      if (overtimeMinutes != null) 'overtime_minutes': overtimeMinutes,
      if (source != null) 'source': source,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShiftRowsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? startAt,
    Value<DateTime>? endAt,
    Value<String>? category,
    Value<int>? breakSeconds,
    Value<String>? payJson,
    Value<String>? company,
    Value<String>? note,
    Value<int>? overtimeMinutes,
    Value<String>? source,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ShiftRowsCompanion(
      id: id ?? this.id,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      category: category ?? this.category,
      breakSeconds: breakSeconds ?? this.breakSeconds,
      payJson: payJson ?? this.payJson,
      company: company ?? this.company,
      note: note ?? this.note,
      overtimeMinutes: overtimeMinutes ?? this.overtimeMinutes,
      source: source ?? this.source,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (startAt.present) {
      map['start_at'] = Variable<DateTime>(startAt.value);
    }
    if (endAt.present) {
      map['end_at'] = Variable<DateTime>(endAt.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (breakSeconds.present) {
      map['break_seconds'] = Variable<int>(breakSeconds.value);
    }
    if (payJson.present) {
      map['pay_json'] = Variable<String>(payJson.value);
    }
    if (company.present) {
      map['company'] = Variable<String>(company.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (overtimeMinutes.present) {
      map['overtime_minutes'] = Variable<int>(overtimeMinutes.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShiftRowsCompanion(')
          ..write('id: $id, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('category: $category, ')
          ..write('breakSeconds: $breakSeconds, ')
          ..write('payJson: $payJson, ')
          ..write('company: $company, ')
          ..write('note: $note, ')
          ..write('overtimeMinutes: $overtimeMinutes, ')
          ..write('source: $source, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ActivePunchRowsTable extends ActivePunchRows
    with TableInfo<$ActivePunchRowsTable, ActivePunchRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActivePunchRowsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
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
  static const VerificationMeta _breakSecondsMeta = const VerificationMeta(
    'breakSeconds',
  );
  @override
  late final GeneratedColumn<int> breakSeconds = GeneratedColumn<int>(
    'break_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _payJsonMeta = const VerificationMeta(
    'payJson',
  );
  @override
  late final GeneratedColumn<String> payJson = GeneratedColumn<String>(
    'pay_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _companyMeta = const VerificationMeta(
    'company',
  );
  @override
  late final GeneratedColumn<String> company = GeneratedColumn<String>(
    'company',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    pausedAt,
    id,
    startedAt,
    category,
    breakSeconds,
    payJson,
    company,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'active_punch_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActivePunchRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('paused_at')) {
      context.handle(
        _pausedAtMeta,
        pausedAt.isAcceptableOrUnknown(data['paused_at']!, _pausedAtMeta),
      );
    }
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
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('break_seconds')) {
      context.handle(
        _breakSecondsMeta,
        breakSeconds.isAcceptableOrUnknown(
          data['break_seconds']!,
          _breakSecondsMeta,
        ),
      );
    }
    if (data.containsKey('pay_json')) {
      context.handle(
        _payJsonMeta,
        payJson.isAcceptableOrUnknown(data['pay_json']!, _payJsonMeta),
      );
    }
    if (data.containsKey('company')) {
      context.handle(
        _companyMeta,
        company.isAcceptableOrUnknown(data['company']!, _companyMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActivePunchRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActivePunchRow(
      pausedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paused_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      breakSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}break_seconds'],
      )!,
      payJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pay_json'],
      )!,
      company: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
    );
  }

  @override
  $ActivePunchRowsTable createAlias(String alias) {
    return $ActivePunchRowsTable(attachedDatabase, alias);
  }
}

class ActivePunchRow extends DataClass implements Insertable<ActivePunchRow> {
  final DateTime? pausedAt;
  final int id;
  final DateTime startedAt;
  final String category;
  final int breakSeconds;
  final String payJson;
  final String company;
  final String note;
  const ActivePunchRow({
    this.pausedAt,
    required this.id,
    required this.startedAt,
    required this.category,
    required this.breakSeconds,
    required this.payJson,
    required this.company,
    required this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || pausedAt != null) {
      map['paused_at'] = Variable<DateTime>(pausedAt);
    }
    map['id'] = Variable<int>(id);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['category'] = Variable<String>(category);
    map['break_seconds'] = Variable<int>(breakSeconds);
    map['pay_json'] = Variable<String>(payJson);
    map['company'] = Variable<String>(company);
    map['note'] = Variable<String>(note);
    return map;
  }

  ActivePunchRowsCompanion toCompanion(bool nullToAbsent) {
    return ActivePunchRowsCompanion(
      pausedAt: pausedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(pausedAt),
      id: Value(id),
      startedAt: Value(startedAt),
      category: Value(category),
      breakSeconds: Value(breakSeconds),
      payJson: Value(payJson),
      company: Value(company),
      note: Value(note),
    );
  }

  factory ActivePunchRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActivePunchRow(
      pausedAt: serializer.fromJson<DateTime?>(json['pausedAt']),
      id: serializer.fromJson<int>(json['id']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      category: serializer.fromJson<String>(json['category']),
      breakSeconds: serializer.fromJson<int>(json['breakSeconds']),
      payJson: serializer.fromJson<String>(json['payJson']),
      company: serializer.fromJson<String>(json['company']),
      note: serializer.fromJson<String>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'pausedAt': serializer.toJson<DateTime?>(pausedAt),
      'id': serializer.toJson<int>(id),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'category': serializer.toJson<String>(category),
      'breakSeconds': serializer.toJson<int>(breakSeconds),
      'payJson': serializer.toJson<String>(payJson),
      'company': serializer.toJson<String>(company),
      'note': serializer.toJson<String>(note),
    };
  }

  ActivePunchRow copyWith({
    Value<DateTime?> pausedAt = const Value.absent(),
    int? id,
    DateTime? startedAt,
    String? category,
    int? breakSeconds,
    String? payJson,
    String? company,
    String? note,
  }) => ActivePunchRow(
    pausedAt: pausedAt.present ? pausedAt.value : this.pausedAt,
    id: id ?? this.id,
    startedAt: startedAt ?? this.startedAt,
    category: category ?? this.category,
    breakSeconds: breakSeconds ?? this.breakSeconds,
    payJson: payJson ?? this.payJson,
    company: company ?? this.company,
    note: note ?? this.note,
  );
  ActivePunchRow copyWithCompanion(ActivePunchRowsCompanion data) {
    return ActivePunchRow(
      pausedAt: data.pausedAt.present ? data.pausedAt.value : this.pausedAt,
      id: data.id.present ? data.id.value : this.id,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      category: data.category.present ? data.category.value : this.category,
      breakSeconds: data.breakSeconds.present
          ? data.breakSeconds.value
          : this.breakSeconds,
      payJson: data.payJson.present ? data.payJson.value : this.payJson,
      company: data.company.present ? data.company.value : this.company,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActivePunchRow(')
          ..write('pausedAt: $pausedAt, ')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('category: $category, ')
          ..write('breakSeconds: $breakSeconds, ')
          ..write('payJson: $payJson, ')
          ..write('company: $company, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    pausedAt,
    id,
    startedAt,
    category,
    breakSeconds,
    payJson,
    company,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActivePunchRow &&
          other.pausedAt == this.pausedAt &&
          other.id == this.id &&
          other.startedAt == this.startedAt &&
          other.category == this.category &&
          other.breakSeconds == this.breakSeconds &&
          other.payJson == this.payJson &&
          other.company == this.company &&
          other.note == this.note);
}

class ActivePunchRowsCompanion extends UpdateCompanion<ActivePunchRow> {
  final Value<DateTime?> pausedAt;
  final Value<int> id;
  final Value<DateTime> startedAt;
  final Value<String> category;
  final Value<int> breakSeconds;
  final Value<String> payJson;
  final Value<String> company;
  final Value<String> note;
  const ActivePunchRowsCompanion({
    this.pausedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.category = const Value.absent(),
    this.breakSeconds = const Value.absent(),
    this.payJson = const Value.absent(),
    this.company = const Value.absent(),
    this.note = const Value.absent(),
  });
  ActivePunchRowsCompanion.insert({
    this.pausedAt = const Value.absent(),
    this.id = const Value.absent(),
    required DateTime startedAt,
    required String category,
    this.breakSeconds = const Value.absent(),
    this.payJson = const Value.absent(),
    this.company = const Value.absent(),
    this.note = const Value.absent(),
  }) : startedAt = Value(startedAt),
       category = Value(category);
  static Insertable<ActivePunchRow> custom({
    Expression<DateTime>? pausedAt,
    Expression<int>? id,
    Expression<DateTime>? startedAt,
    Expression<String>? category,
    Expression<int>? breakSeconds,
    Expression<String>? payJson,
    Expression<String>? company,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (pausedAt != null) 'paused_at': pausedAt,
      if (id != null) 'id': id,
      if (startedAt != null) 'started_at': startedAt,
      if (category != null) 'category': category,
      if (breakSeconds != null) 'break_seconds': breakSeconds,
      if (payJson != null) 'pay_json': payJson,
      if (company != null) 'company': company,
      if (note != null) 'note': note,
    });
  }

  ActivePunchRowsCompanion copyWith({
    Value<DateTime?>? pausedAt,
    Value<int>? id,
    Value<DateTime>? startedAt,
    Value<String>? category,
    Value<int>? breakSeconds,
    Value<String>? payJson,
    Value<String>? company,
    Value<String>? note,
  }) {
    return ActivePunchRowsCompanion(
      pausedAt: pausedAt ?? this.pausedAt,
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      category: category ?? this.category,
      breakSeconds: breakSeconds ?? this.breakSeconds,
      payJson: payJson ?? this.payJson,
      company: company ?? this.company,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (pausedAt.present) {
      map['paused_at'] = Variable<DateTime>(pausedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (breakSeconds.present) {
      map['break_seconds'] = Variable<int>(breakSeconds.value);
    }
    if (payJson.present) {
      map['pay_json'] = Variable<String>(payJson.value);
    }
    if (company.present) {
      map['company'] = Variable<String>(company.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActivePunchRowsCompanion(')
          ..write('pausedAt: $pausedAt, ')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('category: $category, ')
          ..write('breakSeconds: $breakSeconds, ')
          ..write('payJson: $payJson, ')
          ..write('company: $company, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $SettingsRowsTable extends SettingsRows
    with TableInfo<$SettingsRowsTable, SettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _hourlyRateEurMeta = const VerificationMeta(
    'hourlyRateEur',
  );
  @override
  late final GeneratedColumn<double> hourlyRateEur = GeneratedColumn<double>(
    'hourly_rate_eur',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(15.0),
  );
  static const VerificationMeta _roundingModeMeta = const VerificationMeta(
    'roundingMode',
  );
  @override
  late final GeneratedColumn<String> roundingMode = GeneratedColumn<String>(
    'rounding_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('threshold'),
  );
  static const VerificationMeta _roundingIntervalMinutesMeta =
      const VerificationMeta('roundingIntervalMinutes');
  @override
  late final GeneratedColumn<int> roundingIntervalMinutes =
      GeneratedColumn<int>(
        'rounding_interval_minutes',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(30),
      );
  static const VerificationMeta _roundingThresholdMinutesMeta =
      const VerificationMeta('roundingThresholdMinutes');
  @override
  late final GeneratedColumn<int> roundingThresholdMinutes =
      GeneratedColumn<int>(
        'rounding_threshold_minutes',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(15),
      );
  static const VerificationMeta _languageCodeMeta = const VerificationMeta(
    'languageCode',
  );
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
    'language_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('de'),
  );
  static const VerificationMeta _agbAcceptedMeta = const VerificationMeta(
    'agbAccepted',
  );
  @override
  late final GeneratedColumn<bool> agbAccepted = GeneratedColumn<bool>(
    'agb_accepted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("agb_accepted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _privacyAcceptedMeta = const VerificationMeta(
    'privacyAccepted',
  );
  @override
  late final GeneratedColumn<bool> privacyAccepted = GeneratedColumn<bool>(
    'privacy_accepted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("privacy_accepted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _permissionsAcceptedMeta =
      const VerificationMeta('permissionsAccepted');
  @override
  late final GeneratedColumn<bool> permissionsAccepted = GeneratedColumn<bool>(
    'permissions_accepted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("permissions_accepted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _microphoneEnabledMeta = const VerificationMeta(
    'microphoneEnabled',
  );
  @override
  late final GeneratedColumn<bool> microphoneEnabled = GeneratedColumn<bool>(
    'microphone_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("microphone_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _consentAcceptedAtMeta = const VerificationMeta(
    'consentAcceptedAt',
  );
  @override
  late final GeneratedColumn<DateTime> consentAcceptedAt =
      GeneratedColumn<DateTime>(
        'consent_accepted_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _profileJsonMeta = const VerificationMeta(
    'profileJson',
  );
  @override
  late final GeneratedColumn<String> profileJson = GeneratedColumn<String>(
    'profile_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _tourCompletedMeta = const VerificationMeta(
    'tourCompleted',
  );
  @override
  late final GeneratedColumn<bool> tourCompleted = GeneratedColumn<bool>(
    'tour_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("tour_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    hourlyRateEur,
    roundingMode,
    roundingIntervalMinutes,
    roundingThresholdMinutes,
    languageCode,
    agbAccepted,
    privacyAccepted,
    permissionsAccepted,
    microphoneEnabled,
    consentAcceptedAt,
    profileJson,
    tourCompleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('hourly_rate_eur')) {
      context.handle(
        _hourlyRateEurMeta,
        hourlyRateEur.isAcceptableOrUnknown(
          data['hourly_rate_eur']!,
          _hourlyRateEurMeta,
        ),
      );
    }
    if (data.containsKey('rounding_mode')) {
      context.handle(
        _roundingModeMeta,
        roundingMode.isAcceptableOrUnknown(
          data['rounding_mode']!,
          _roundingModeMeta,
        ),
      );
    }
    if (data.containsKey('rounding_interval_minutes')) {
      context.handle(
        _roundingIntervalMinutesMeta,
        roundingIntervalMinutes.isAcceptableOrUnknown(
          data['rounding_interval_minutes']!,
          _roundingIntervalMinutesMeta,
        ),
      );
    }
    if (data.containsKey('rounding_threshold_minutes')) {
      context.handle(
        _roundingThresholdMinutesMeta,
        roundingThresholdMinutes.isAcceptableOrUnknown(
          data['rounding_threshold_minutes']!,
          _roundingThresholdMinutesMeta,
        ),
      );
    }
    if (data.containsKey('language_code')) {
      context.handle(
        _languageCodeMeta,
        languageCode.isAcceptableOrUnknown(
          data['language_code']!,
          _languageCodeMeta,
        ),
      );
    }
    if (data.containsKey('agb_accepted')) {
      context.handle(
        _agbAcceptedMeta,
        agbAccepted.isAcceptableOrUnknown(
          data['agb_accepted']!,
          _agbAcceptedMeta,
        ),
      );
    }
    if (data.containsKey('privacy_accepted')) {
      context.handle(
        _privacyAcceptedMeta,
        privacyAccepted.isAcceptableOrUnknown(
          data['privacy_accepted']!,
          _privacyAcceptedMeta,
        ),
      );
    }
    if (data.containsKey('permissions_accepted')) {
      context.handle(
        _permissionsAcceptedMeta,
        permissionsAccepted.isAcceptableOrUnknown(
          data['permissions_accepted']!,
          _permissionsAcceptedMeta,
        ),
      );
    }
    if (data.containsKey('microphone_enabled')) {
      context.handle(
        _microphoneEnabledMeta,
        microphoneEnabled.isAcceptableOrUnknown(
          data['microphone_enabled']!,
          _microphoneEnabledMeta,
        ),
      );
    }
    if (data.containsKey('consent_accepted_at')) {
      context.handle(
        _consentAcceptedAtMeta,
        consentAcceptedAt.isAcceptableOrUnknown(
          data['consent_accepted_at']!,
          _consentAcceptedAtMeta,
        ),
      );
    }
    if (data.containsKey('profile_json')) {
      context.handle(
        _profileJsonMeta,
        profileJson.isAcceptableOrUnknown(
          data['profile_json']!,
          _profileJsonMeta,
        ),
      );
    }
    if (data.containsKey('tour_completed')) {
      context.handle(
        _tourCompletedMeta,
        tourCompleted.isAcceptableOrUnknown(
          data['tour_completed']!,
          _tourCompletedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingsRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      hourlyRateEur: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}hourly_rate_eur'],
      )!,
      roundingMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rounding_mode'],
      )!,
      roundingIntervalMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rounding_interval_minutes'],
      )!,
      roundingThresholdMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rounding_threshold_minutes'],
      )!,
      languageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_code'],
      )!,
      agbAccepted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}agb_accepted'],
      )!,
      privacyAccepted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}privacy_accepted'],
      )!,
      permissionsAccepted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}permissions_accepted'],
      )!,
      microphoneEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}microphone_enabled'],
      )!,
      consentAcceptedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}consent_accepted_at'],
      ),
      profileJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_json'],
      )!,
      tourCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}tour_completed'],
      )!,
    );
  }

  @override
  $SettingsRowsTable createAlias(String alias) {
    return $SettingsRowsTable(attachedDatabase, alias);
  }
}

class SettingsRow extends DataClass implements Insertable<SettingsRow> {
  final int id;
  final double hourlyRateEur;
  final String roundingMode;
  final int roundingIntervalMinutes;
  final int roundingThresholdMinutes;
  final String languageCode;
  final bool agbAccepted;
  final bool privacyAccepted;
  final bool permissionsAccepted;
  final bool microphoneEnabled;
  final DateTime? consentAcceptedAt;
  final String profileJson;
  final bool tourCompleted;
  const SettingsRow({
    required this.id,
    required this.hourlyRateEur,
    required this.roundingMode,
    required this.roundingIntervalMinutes,
    required this.roundingThresholdMinutes,
    required this.languageCode,
    required this.agbAccepted,
    required this.privacyAccepted,
    required this.permissionsAccepted,
    required this.microphoneEnabled,
    this.consentAcceptedAt,
    required this.profileJson,
    required this.tourCompleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['hourly_rate_eur'] = Variable<double>(hourlyRateEur);
    map['rounding_mode'] = Variable<String>(roundingMode);
    map['rounding_interval_minutes'] = Variable<int>(roundingIntervalMinutes);
    map['rounding_threshold_minutes'] = Variable<int>(roundingThresholdMinutes);
    map['language_code'] = Variable<String>(languageCode);
    map['agb_accepted'] = Variable<bool>(agbAccepted);
    map['privacy_accepted'] = Variable<bool>(privacyAccepted);
    map['permissions_accepted'] = Variable<bool>(permissionsAccepted);
    map['microphone_enabled'] = Variable<bool>(microphoneEnabled);
    if (!nullToAbsent || consentAcceptedAt != null) {
      map['consent_accepted_at'] = Variable<DateTime>(consentAcceptedAt);
    }
    map['profile_json'] = Variable<String>(profileJson);
    map['tour_completed'] = Variable<bool>(tourCompleted);
    return map;
  }

  SettingsRowsCompanion toCompanion(bool nullToAbsent) {
    return SettingsRowsCompanion(
      id: Value(id),
      hourlyRateEur: Value(hourlyRateEur),
      roundingMode: Value(roundingMode),
      roundingIntervalMinutes: Value(roundingIntervalMinutes),
      roundingThresholdMinutes: Value(roundingThresholdMinutes),
      languageCode: Value(languageCode),
      agbAccepted: Value(agbAccepted),
      privacyAccepted: Value(privacyAccepted),
      permissionsAccepted: Value(permissionsAccepted),
      microphoneEnabled: Value(microphoneEnabled),
      consentAcceptedAt: consentAcceptedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(consentAcceptedAt),
      profileJson: Value(profileJson),
      tourCompleted: Value(tourCompleted),
    );
  }

  factory SettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingsRow(
      id: serializer.fromJson<int>(json['id']),
      hourlyRateEur: serializer.fromJson<double>(json['hourlyRateEur']),
      roundingMode: serializer.fromJson<String>(json['roundingMode']),
      roundingIntervalMinutes: serializer.fromJson<int>(
        json['roundingIntervalMinutes'],
      ),
      roundingThresholdMinutes: serializer.fromJson<int>(
        json['roundingThresholdMinutes'],
      ),
      languageCode: serializer.fromJson<String>(json['languageCode']),
      agbAccepted: serializer.fromJson<bool>(json['agbAccepted']),
      privacyAccepted: serializer.fromJson<bool>(json['privacyAccepted']),
      permissionsAccepted: serializer.fromJson<bool>(
        json['permissionsAccepted'],
      ),
      microphoneEnabled: serializer.fromJson<bool>(json['microphoneEnabled']),
      consentAcceptedAt: serializer.fromJson<DateTime?>(
        json['consentAcceptedAt'],
      ),
      profileJson: serializer.fromJson<String>(json['profileJson']),
      tourCompleted: serializer.fromJson<bool>(json['tourCompleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'hourlyRateEur': serializer.toJson<double>(hourlyRateEur),
      'roundingMode': serializer.toJson<String>(roundingMode),
      'roundingIntervalMinutes': serializer.toJson<int>(
        roundingIntervalMinutes,
      ),
      'roundingThresholdMinutes': serializer.toJson<int>(
        roundingThresholdMinutes,
      ),
      'languageCode': serializer.toJson<String>(languageCode),
      'agbAccepted': serializer.toJson<bool>(agbAccepted),
      'privacyAccepted': serializer.toJson<bool>(privacyAccepted),
      'permissionsAccepted': serializer.toJson<bool>(permissionsAccepted),
      'microphoneEnabled': serializer.toJson<bool>(microphoneEnabled),
      'consentAcceptedAt': serializer.toJson<DateTime?>(consentAcceptedAt),
      'profileJson': serializer.toJson<String>(profileJson),
      'tourCompleted': serializer.toJson<bool>(tourCompleted),
    };
  }

  SettingsRow copyWith({
    int? id,
    double? hourlyRateEur,
    String? roundingMode,
    int? roundingIntervalMinutes,
    int? roundingThresholdMinutes,
    String? languageCode,
    bool? agbAccepted,
    bool? privacyAccepted,
    bool? permissionsAccepted,
    bool? microphoneEnabled,
    Value<DateTime?> consentAcceptedAt = const Value.absent(),
    String? profileJson,
    bool? tourCompleted,
  }) => SettingsRow(
    id: id ?? this.id,
    hourlyRateEur: hourlyRateEur ?? this.hourlyRateEur,
    roundingMode: roundingMode ?? this.roundingMode,
    roundingIntervalMinutes:
        roundingIntervalMinutes ?? this.roundingIntervalMinutes,
    roundingThresholdMinutes:
        roundingThresholdMinutes ?? this.roundingThresholdMinutes,
    languageCode: languageCode ?? this.languageCode,
    agbAccepted: agbAccepted ?? this.agbAccepted,
    privacyAccepted: privacyAccepted ?? this.privacyAccepted,
    permissionsAccepted: permissionsAccepted ?? this.permissionsAccepted,
    microphoneEnabled: microphoneEnabled ?? this.microphoneEnabled,
    consentAcceptedAt: consentAcceptedAt.present
        ? consentAcceptedAt.value
        : this.consentAcceptedAt,
    profileJson: profileJson ?? this.profileJson,
    tourCompleted: tourCompleted ?? this.tourCompleted,
  );
  SettingsRow copyWithCompanion(SettingsRowsCompanion data) {
    return SettingsRow(
      id: data.id.present ? data.id.value : this.id,
      hourlyRateEur: data.hourlyRateEur.present
          ? data.hourlyRateEur.value
          : this.hourlyRateEur,
      roundingMode: data.roundingMode.present
          ? data.roundingMode.value
          : this.roundingMode,
      roundingIntervalMinutes: data.roundingIntervalMinutes.present
          ? data.roundingIntervalMinutes.value
          : this.roundingIntervalMinutes,
      roundingThresholdMinutes: data.roundingThresholdMinutes.present
          ? data.roundingThresholdMinutes.value
          : this.roundingThresholdMinutes,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
      agbAccepted: data.agbAccepted.present
          ? data.agbAccepted.value
          : this.agbAccepted,
      privacyAccepted: data.privacyAccepted.present
          ? data.privacyAccepted.value
          : this.privacyAccepted,
      permissionsAccepted: data.permissionsAccepted.present
          ? data.permissionsAccepted.value
          : this.permissionsAccepted,
      microphoneEnabled: data.microphoneEnabled.present
          ? data.microphoneEnabled.value
          : this.microphoneEnabled,
      consentAcceptedAt: data.consentAcceptedAt.present
          ? data.consentAcceptedAt.value
          : this.consentAcceptedAt,
      profileJson: data.profileJson.present
          ? data.profileJson.value
          : this.profileJson,
      tourCompleted: data.tourCompleted.present
          ? data.tourCompleted.value
          : this.tourCompleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingsRow(')
          ..write('id: $id, ')
          ..write('hourlyRateEur: $hourlyRateEur, ')
          ..write('roundingMode: $roundingMode, ')
          ..write('roundingIntervalMinutes: $roundingIntervalMinutes, ')
          ..write('roundingThresholdMinutes: $roundingThresholdMinutes, ')
          ..write('languageCode: $languageCode, ')
          ..write('agbAccepted: $agbAccepted, ')
          ..write('privacyAccepted: $privacyAccepted, ')
          ..write('permissionsAccepted: $permissionsAccepted, ')
          ..write('microphoneEnabled: $microphoneEnabled, ')
          ..write('consentAcceptedAt: $consentAcceptedAt, ')
          ..write('profileJson: $profileJson, ')
          ..write('tourCompleted: $tourCompleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    hourlyRateEur,
    roundingMode,
    roundingIntervalMinutes,
    roundingThresholdMinutes,
    languageCode,
    agbAccepted,
    privacyAccepted,
    permissionsAccepted,
    microphoneEnabled,
    consentAcceptedAt,
    profileJson,
    tourCompleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingsRow &&
          other.id == this.id &&
          other.hourlyRateEur == this.hourlyRateEur &&
          other.roundingMode == this.roundingMode &&
          other.roundingIntervalMinutes == this.roundingIntervalMinutes &&
          other.roundingThresholdMinutes == this.roundingThresholdMinutes &&
          other.languageCode == this.languageCode &&
          other.agbAccepted == this.agbAccepted &&
          other.privacyAccepted == this.privacyAccepted &&
          other.permissionsAccepted == this.permissionsAccepted &&
          other.microphoneEnabled == this.microphoneEnabled &&
          other.consentAcceptedAt == this.consentAcceptedAt &&
          other.profileJson == this.profileJson &&
          other.tourCompleted == this.tourCompleted);
}

class SettingsRowsCompanion extends UpdateCompanion<SettingsRow> {
  final Value<int> id;
  final Value<double> hourlyRateEur;
  final Value<String> roundingMode;
  final Value<int> roundingIntervalMinutes;
  final Value<int> roundingThresholdMinutes;
  final Value<String> languageCode;
  final Value<bool> agbAccepted;
  final Value<bool> privacyAccepted;
  final Value<bool> permissionsAccepted;
  final Value<bool> microphoneEnabled;
  final Value<DateTime?> consentAcceptedAt;
  final Value<String> profileJson;
  final Value<bool> tourCompleted;
  const SettingsRowsCompanion({
    this.id = const Value.absent(),
    this.hourlyRateEur = const Value.absent(),
    this.roundingMode = const Value.absent(),
    this.roundingIntervalMinutes = const Value.absent(),
    this.roundingThresholdMinutes = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.agbAccepted = const Value.absent(),
    this.privacyAccepted = const Value.absent(),
    this.permissionsAccepted = const Value.absent(),
    this.microphoneEnabled = const Value.absent(),
    this.consentAcceptedAt = const Value.absent(),
    this.profileJson = const Value.absent(),
    this.tourCompleted = const Value.absent(),
  });
  SettingsRowsCompanion.insert({
    this.id = const Value.absent(),
    this.hourlyRateEur = const Value.absent(),
    this.roundingMode = const Value.absent(),
    this.roundingIntervalMinutes = const Value.absent(),
    this.roundingThresholdMinutes = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.agbAccepted = const Value.absent(),
    this.privacyAccepted = const Value.absent(),
    this.permissionsAccepted = const Value.absent(),
    this.microphoneEnabled = const Value.absent(),
    this.consentAcceptedAt = const Value.absent(),
    this.profileJson = const Value.absent(),
    this.tourCompleted = const Value.absent(),
  });
  static Insertable<SettingsRow> custom({
    Expression<int>? id,
    Expression<double>? hourlyRateEur,
    Expression<String>? roundingMode,
    Expression<int>? roundingIntervalMinutes,
    Expression<int>? roundingThresholdMinutes,
    Expression<String>? languageCode,
    Expression<bool>? agbAccepted,
    Expression<bool>? privacyAccepted,
    Expression<bool>? permissionsAccepted,
    Expression<bool>? microphoneEnabled,
    Expression<DateTime>? consentAcceptedAt,
    Expression<String>? profileJson,
    Expression<bool>? tourCompleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (hourlyRateEur != null) 'hourly_rate_eur': hourlyRateEur,
      if (roundingMode != null) 'rounding_mode': roundingMode,
      if (roundingIntervalMinutes != null)
        'rounding_interval_minutes': roundingIntervalMinutes,
      if (roundingThresholdMinutes != null)
        'rounding_threshold_minutes': roundingThresholdMinutes,
      if (languageCode != null) 'language_code': languageCode,
      if (agbAccepted != null) 'agb_accepted': agbAccepted,
      if (privacyAccepted != null) 'privacy_accepted': privacyAccepted,
      if (permissionsAccepted != null)
        'permissions_accepted': permissionsAccepted,
      if (microphoneEnabled != null) 'microphone_enabled': microphoneEnabled,
      if (consentAcceptedAt != null) 'consent_accepted_at': consentAcceptedAt,
      if (profileJson != null) 'profile_json': profileJson,
      if (tourCompleted != null) 'tour_completed': tourCompleted,
    });
  }

  SettingsRowsCompanion copyWith({
    Value<int>? id,
    Value<double>? hourlyRateEur,
    Value<String>? roundingMode,
    Value<int>? roundingIntervalMinutes,
    Value<int>? roundingThresholdMinutes,
    Value<String>? languageCode,
    Value<bool>? agbAccepted,
    Value<bool>? privacyAccepted,
    Value<bool>? permissionsAccepted,
    Value<bool>? microphoneEnabled,
    Value<DateTime?>? consentAcceptedAt,
    Value<String>? profileJson,
    Value<bool>? tourCompleted,
  }) {
    return SettingsRowsCompanion(
      id: id ?? this.id,
      hourlyRateEur: hourlyRateEur ?? this.hourlyRateEur,
      roundingMode: roundingMode ?? this.roundingMode,
      roundingIntervalMinutes:
          roundingIntervalMinutes ?? this.roundingIntervalMinutes,
      roundingThresholdMinutes:
          roundingThresholdMinutes ?? this.roundingThresholdMinutes,
      languageCode: languageCode ?? this.languageCode,
      agbAccepted: agbAccepted ?? this.agbAccepted,
      privacyAccepted: privacyAccepted ?? this.privacyAccepted,
      permissionsAccepted: permissionsAccepted ?? this.permissionsAccepted,
      microphoneEnabled: microphoneEnabled ?? this.microphoneEnabled,
      consentAcceptedAt: consentAcceptedAt ?? this.consentAcceptedAt,
      profileJson: profileJson ?? this.profileJson,
      tourCompleted: tourCompleted ?? this.tourCompleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (hourlyRateEur.present) {
      map['hourly_rate_eur'] = Variable<double>(hourlyRateEur.value);
    }
    if (roundingMode.present) {
      map['rounding_mode'] = Variable<String>(roundingMode.value);
    }
    if (roundingIntervalMinutes.present) {
      map['rounding_interval_minutes'] = Variable<int>(
        roundingIntervalMinutes.value,
      );
    }
    if (roundingThresholdMinutes.present) {
      map['rounding_threshold_minutes'] = Variable<int>(
        roundingThresholdMinutes.value,
      );
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (agbAccepted.present) {
      map['agb_accepted'] = Variable<bool>(agbAccepted.value);
    }
    if (privacyAccepted.present) {
      map['privacy_accepted'] = Variable<bool>(privacyAccepted.value);
    }
    if (permissionsAccepted.present) {
      map['permissions_accepted'] = Variable<bool>(permissionsAccepted.value);
    }
    if (microphoneEnabled.present) {
      map['microphone_enabled'] = Variable<bool>(microphoneEnabled.value);
    }
    if (consentAcceptedAt.present) {
      map['consent_accepted_at'] = Variable<DateTime>(consentAcceptedAt.value);
    }
    if (profileJson.present) {
      map['profile_json'] = Variable<String>(profileJson.value);
    }
    if (tourCompleted.present) {
      map['tour_completed'] = Variable<bool>(tourCompleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsRowsCompanion(')
          ..write('id: $id, ')
          ..write('hourlyRateEur: $hourlyRateEur, ')
          ..write('roundingMode: $roundingMode, ')
          ..write('roundingIntervalMinutes: $roundingIntervalMinutes, ')
          ..write('roundingThresholdMinutes: $roundingThresholdMinutes, ')
          ..write('languageCode: $languageCode, ')
          ..write('agbAccepted: $agbAccepted, ')
          ..write('privacyAccepted: $privacyAccepted, ')
          ..write('permissionsAccepted: $permissionsAccepted, ')
          ..write('microphoneEnabled: $microphoneEnabled, ')
          ..write('consentAcceptedAt: $consentAcceptedAt, ')
          ..write('profileJson: $profileJson, ')
          ..write('tourCompleted: $tourCompleted')
          ..write(')'))
        .toString();
  }
}

class $BusinessRowsTable extends BusinessRows
    with TableInfo<$BusinessRowsTable, BusinessRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BusinessRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
  );
  static const VerificationMeta _configMeta = const VerificationMeta('config');
  @override
  late final GeneratedColumn<String> config = GeneratedColumn<String>(
    'config',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, enabled, config];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'business_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<BusinessRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    } else if (isInserting) {
      context.missing(_enabledMeta);
    }
    if (data.containsKey('config')) {
      context.handle(
        _configMeta,
        config.isAcceptableOrUnknown(data['config']!, _configMeta),
      );
    } else if (isInserting) {
      context.missing(_configMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BusinessRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BusinessRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      config: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}config'],
      )!,
    );
  }

  @override
  $BusinessRowsTable createAlias(String alias) {
    return $BusinessRowsTable(attachedDatabase, alias);
  }
}

class BusinessRow extends DataClass implements Insertable<BusinessRow> {
  final int id;
  final bool enabled;
  final String config;
  const BusinessRow({
    required this.id,
    required this.enabled,
    required this.config,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['enabled'] = Variable<bool>(enabled);
    map['config'] = Variable<String>(config);
    return map;
  }

  BusinessRowsCompanion toCompanion(bool nullToAbsent) {
    return BusinessRowsCompanion(
      id: Value(id),
      enabled: Value(enabled),
      config: Value(config),
    );
  }

  factory BusinessRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BusinessRow(
      id: serializer.fromJson<int>(json['id']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      config: serializer.fromJson<String>(json['config']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'enabled': serializer.toJson<bool>(enabled),
      'config': serializer.toJson<String>(config),
    };
  }

  BusinessRow copyWith({int? id, bool? enabled, String? config}) => BusinessRow(
    id: id ?? this.id,
    enabled: enabled ?? this.enabled,
    config: config ?? this.config,
  );
  BusinessRow copyWithCompanion(BusinessRowsCompanion data) {
    return BusinessRow(
      id: data.id.present ? data.id.value : this.id,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      config: data.config.present ? data.config.value : this.config,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BusinessRow(')
          ..write('id: $id, ')
          ..write('enabled: $enabled, ')
          ..write('config: $config')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, enabled, config);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BusinessRow &&
          other.id == this.id &&
          other.enabled == this.enabled &&
          other.config == this.config);
}

class BusinessRowsCompanion extends UpdateCompanion<BusinessRow> {
  final Value<int> id;
  final Value<bool> enabled;
  final Value<String> config;
  const BusinessRowsCompanion({
    this.id = const Value.absent(),
    this.enabled = const Value.absent(),
    this.config = const Value.absent(),
  });
  BusinessRowsCompanion.insert({
    this.id = const Value.absent(),
    required bool enabled,
    required String config,
  }) : enabled = Value(enabled),
       config = Value(config);
  static Insertable<BusinessRow> custom({
    Expression<int>? id,
    Expression<bool>? enabled,
    Expression<String>? config,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (enabled != null) 'enabled': enabled,
      if (config != null) 'config': config,
    });
  }

  BusinessRowsCompanion copyWith({
    Value<int>? id,
    Value<bool>? enabled,
    Value<String>? config,
  }) {
    return BusinessRowsCompanion(
      id: id ?? this.id,
      enabled: enabled ?? this.enabled,
      config: config ?? this.config,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (config.present) {
      map['config'] = Variable<String>(config.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BusinessRowsCompanion(')
          ..write('id: $id, ')
          ..write('enabled: $enabled, ')
          ..write('config: $config')
          ..write(')'))
        .toString();
  }
}

class $EmployeeRowsTable extends EmployeeRows
    with TableInfo<$EmployeeRowsTable, EmployeeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmployeeRowsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<String> number = GeneratedColumn<String>(
    'number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _detailsMeta = const VerificationMeta(
    'details',
  );
  @override
  late final GeneratedColumn<String> details = GeneratedColumn<String>(
    'details',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  @override
  late final GeneratedColumn<bool> archived = GeneratedColumn<bool>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, number, details, archived];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'employee_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<EmployeeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    }
    if (data.containsKey('details')) {
      context.handle(
        _detailsMeta,
        details.isAcceptableOrUnknown(data['details']!, _detailsMeta),
      );
    } else if (isInserting) {
      context.missing(_detailsMeta);
    }
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EmployeeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EmployeeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      number: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}number'],
      ),
      details: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}details'],
      )!,
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archived'],
      )!,
    );
  }

  @override
  $EmployeeRowsTable createAlias(String alias) {
    return $EmployeeRowsTable(attachedDatabase, alias);
  }
}

class EmployeeRow extends DataClass implements Insertable<EmployeeRow> {
  final int id;
  final String name;
  final String? number;
  final String details;
  final bool archived;
  const EmployeeRow({
    required this.id,
    required this.name,
    this.number,
    required this.details,
    required this.archived,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || number != null) {
      map['number'] = Variable<String>(number);
    }
    map['details'] = Variable<String>(details);
    map['archived'] = Variable<bool>(archived);
    return map;
  }

  EmployeeRowsCompanion toCompanion(bool nullToAbsent) {
    return EmployeeRowsCompanion(
      id: Value(id),
      name: Value(name),
      number: number == null && nullToAbsent
          ? const Value.absent()
          : Value(number),
      details: Value(details),
      archived: Value(archived),
    );
  }

  factory EmployeeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EmployeeRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      number: serializer.fromJson<String?>(json['number']),
      details: serializer.fromJson<String>(json['details']),
      archived: serializer.fromJson<bool>(json['archived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'number': serializer.toJson<String?>(number),
      'details': serializer.toJson<String>(details),
      'archived': serializer.toJson<bool>(archived),
    };
  }

  EmployeeRow copyWith({
    int? id,
    String? name,
    Value<String?> number = const Value.absent(),
    String? details,
    bool? archived,
  }) => EmployeeRow(
    id: id ?? this.id,
    name: name ?? this.name,
    number: number.present ? number.value : this.number,
    details: details ?? this.details,
    archived: archived ?? this.archived,
  );
  EmployeeRow copyWithCompanion(EmployeeRowsCompanion data) {
    return EmployeeRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      number: data.number.present ? data.number.value : this.number,
      details: data.details.present ? data.details.value : this.details,
      archived: data.archived.present ? data.archived.value : this.archived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EmployeeRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('number: $number, ')
          ..write('details: $details, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, number, details, archived);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmployeeRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.number == this.number &&
          other.details == this.details &&
          other.archived == this.archived);
}

class EmployeeRowsCompanion extends UpdateCompanion<EmployeeRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> number;
  final Value<String> details;
  final Value<bool> archived;
  const EmployeeRowsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.number = const Value.absent(),
    this.details = const Value.absent(),
    this.archived = const Value.absent(),
  });
  EmployeeRowsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.number = const Value.absent(),
    required String details,
    this.archived = const Value.absent(),
  }) : name = Value(name),
       details = Value(details);
  static Insertable<EmployeeRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? number,
    Expression<String>? details,
    Expression<bool>? archived,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (number != null) 'number': number,
      if (details != null) 'details': details,
      if (archived != null) 'archived': archived,
    });
  }

  EmployeeRowsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? number,
    Value<String>? details,
    Value<bool>? archived,
  }) {
    return EmployeeRowsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      number: number ?? this.number,
      details: details ?? this.details,
      archived: archived ?? this.archived,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (number.present) {
      map['number'] = Variable<String>(number.value);
    }
    if (details.present) {
      map['details'] = Variable<String>(details.value);
    }
    if (archived.present) {
      map['archived'] = Variable<bool>(archived.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmployeeRowsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('number: $number, ')
          ..write('details: $details, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }
}

class $EmployeeRateRowsTable extends EmployeeRateRows
    with TableInfo<$EmployeeRateRowsTable, EmployeeRateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmployeeRateRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _employeeMeta = const VerificationMeta(
    'employee',
  );
  @override
  late final GeneratedColumn<int> employee = GeneratedColumn<int>(
    'employee',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES employee_rows(id)',
  );
  static const VerificationMeta _sinceMeta = const VerificationMeta('since');
  @override
  late final GeneratedColumn<int> since = GeneratedColumn<int>(
    'since',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _termsMeta = const VerificationMeta('terms');
  @override
  late final GeneratedColumn<String> terms = GeneratedColumn<String>(
    'terms',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [employee, since, terms];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'employee_rate_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<EmployeeRateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('employee')) {
      context.handle(
        _employeeMeta,
        employee.isAcceptableOrUnknown(data['employee']!, _employeeMeta),
      );
    } else if (isInserting) {
      context.missing(_employeeMeta);
    }
    if (data.containsKey('since')) {
      context.handle(
        _sinceMeta,
        since.isAcceptableOrUnknown(data['since']!, _sinceMeta),
      );
    } else if (isInserting) {
      context.missing(_sinceMeta);
    }
    if (data.containsKey('terms')) {
      context.handle(
        _termsMeta,
        terms.isAcceptableOrUnknown(data['terms']!, _termsMeta),
      );
    } else if (isInserting) {
      context.missing(_termsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {employee, since};
  @override
  EmployeeRateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EmployeeRateRow(
      employee: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}employee'],
      )!,
      since: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}since'],
      )!,
      terms: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}terms'],
      )!,
    );
  }

  @override
  $EmployeeRateRowsTable createAlias(String alias) {
    return $EmployeeRateRowsTable(attachedDatabase, alias);
  }
}

class EmployeeRateRow extends DataClass implements Insertable<EmployeeRateRow> {
  final int employee;
  final int since;
  final String terms;
  const EmployeeRateRow({
    required this.employee,
    required this.since,
    required this.terms,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['employee'] = Variable<int>(employee);
    map['since'] = Variable<int>(since);
    map['terms'] = Variable<String>(terms);
    return map;
  }

  EmployeeRateRowsCompanion toCompanion(bool nullToAbsent) {
    return EmployeeRateRowsCompanion(
      employee: Value(employee),
      since: Value(since),
      terms: Value(terms),
    );
  }

  factory EmployeeRateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EmployeeRateRow(
      employee: serializer.fromJson<int>(json['employee']),
      since: serializer.fromJson<int>(json['since']),
      terms: serializer.fromJson<String>(json['terms']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'employee': serializer.toJson<int>(employee),
      'since': serializer.toJson<int>(since),
      'terms': serializer.toJson<String>(terms),
    };
  }

  EmployeeRateRow copyWith({int? employee, int? since, String? terms}) =>
      EmployeeRateRow(
        employee: employee ?? this.employee,
        since: since ?? this.since,
        terms: terms ?? this.terms,
      );
  EmployeeRateRow copyWithCompanion(EmployeeRateRowsCompanion data) {
    return EmployeeRateRow(
      employee: data.employee.present ? data.employee.value : this.employee,
      since: data.since.present ? data.since.value : this.since,
      terms: data.terms.present ? data.terms.value : this.terms,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EmployeeRateRow(')
          ..write('employee: $employee, ')
          ..write('since: $since, ')
          ..write('terms: $terms')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(employee, since, terms);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmployeeRateRow &&
          other.employee == this.employee &&
          other.since == this.since &&
          other.terms == this.terms);
}

class EmployeeRateRowsCompanion extends UpdateCompanion<EmployeeRateRow> {
  final Value<int> employee;
  final Value<int> since;
  final Value<String> terms;
  final Value<int> rowid;
  const EmployeeRateRowsCompanion({
    this.employee = const Value.absent(),
    this.since = const Value.absent(),
    this.terms = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EmployeeRateRowsCompanion.insert({
    required int employee,
    required int since,
    required String terms,
    this.rowid = const Value.absent(),
  }) : employee = Value(employee),
       since = Value(since),
       terms = Value(terms);
  static Insertable<EmployeeRateRow> custom({
    Expression<int>? employee,
    Expression<int>? since,
    Expression<String>? terms,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (employee != null) 'employee': employee,
      if (since != null) 'since': since,
      if (terms != null) 'terms': terms,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EmployeeRateRowsCompanion copyWith({
    Value<int>? employee,
    Value<int>? since,
    Value<String>? terms,
    Value<int>? rowid,
  }) {
    return EmployeeRateRowsCompanion(
      employee: employee ?? this.employee,
      since: since ?? this.since,
      terms: terms ?? this.terms,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (employee.present) {
      map['employee'] = Variable<int>(employee.value);
    }
    if (since.present) {
      map['since'] = Variable<int>(since.value);
    }
    if (terms.present) {
      map['terms'] = Variable<String>(terms.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmployeeRateRowsCompanion(')
          ..write('employee: $employee, ')
          ..write('since: $since, ')
          ..write('terms: $terms, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TeamShiftRowsTable extends TeamShiftRows
    with TableInfo<$TeamShiftRowsTable, TeamShiftRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TeamShiftRowsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _employeeMeta = const VerificationMeta(
    'employee',
  );
  @override
  late final GeneratedColumn<int> employee = GeneratedColumn<int>(
    'employee',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES employee_rows(id)',
  );
  static const VerificationMeta _startMeta = const VerificationMeta('start');
  @override
  late final GeneratedColumn<int> start = GeneratedColumn<int>(
    'start',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finishMeta = const VerificationMeta('finish');
  @override
  late final GeneratedColumn<int> finish = GeneratedColumn<int>(
    'finish',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startOffsetMeta = const VerificationMeta(
    'startOffset',
  );
  @override
  late final GeneratedColumn<int> startOffset = GeneratedColumn<int>(
    'start_offset',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endOffsetMeta = const VerificationMeta(
    'endOffset',
  );
  @override
  late final GeneratedColumn<int> endOffset = GeneratedColumn<int>(
    'end_offset',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _termsMeta = const VerificationMeta('terms');
  @override
  late final GeneratedColumn<String> terms = GeneratedColumn<String>(
    'terms',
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
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _overtimeMeta = const VerificationMeta(
    'overtime',
  );
  @override
  late final GeneratedColumn<int> overtime = GeneratedColumn<int>(
    'overtime',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _breakMinutesMeta = const VerificationMeta(
    'breakMinutes',
  );
  @override
  late final GeneratedColumn<int> breakMinutes = GeneratedColumn<int>(
    'break_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _liveMeta = const VerificationMeta('live');
  @override
  late final GeneratedColumn<bool> live = GeneratedColumn<bool>(
    'live',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("live" IN (0, 1))',
    ),
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  @override
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    employee,
    start,
    finish,
    startOffset,
    endOffset,
    terms,
    category,
    note,
    overtime,
    breakMinutes,
    live,
    revision,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'team_shift_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<TeamShiftRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('employee')) {
      context.handle(
        _employeeMeta,
        employee.isAcceptableOrUnknown(data['employee']!, _employeeMeta),
      );
    } else if (isInserting) {
      context.missing(_employeeMeta);
    }
    if (data.containsKey('start')) {
      context.handle(
        _startMeta,
        start.isAcceptableOrUnknown(data['start']!, _startMeta),
      );
    } else if (isInserting) {
      context.missing(_startMeta);
    }
    if (data.containsKey('finish')) {
      context.handle(
        _finishMeta,
        finish.isAcceptableOrUnknown(data['finish']!, _finishMeta),
      );
    }
    if (data.containsKey('start_offset')) {
      context.handle(
        _startOffsetMeta,
        startOffset.isAcceptableOrUnknown(
          data['start_offset']!,
          _startOffsetMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startOffsetMeta);
    }
    if (data.containsKey('end_offset')) {
      context.handle(
        _endOffsetMeta,
        endOffset.isAcceptableOrUnknown(data['end_offset']!, _endOffsetMeta),
      );
    }
    if (data.containsKey('terms')) {
      context.handle(
        _termsMeta,
        terms.isAcceptableOrUnknown(data['terms']!, _termsMeta),
      );
    } else if (isInserting) {
      context.missing(_termsMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    } else if (isInserting) {
      context.missing(_noteMeta);
    }
    if (data.containsKey('overtime')) {
      context.handle(
        _overtimeMeta,
        overtime.isAcceptableOrUnknown(data['overtime']!, _overtimeMeta),
      );
    } else if (isInserting) {
      context.missing(_overtimeMeta);
    }
    if (data.containsKey('break_minutes')) {
      context.handle(
        _breakMinutesMeta,
        breakMinutes.isAcceptableOrUnknown(
          data['break_minutes']!,
          _breakMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_breakMinutesMeta);
    }
    if (data.containsKey('live')) {
      context.handle(
        _liveMeta,
        live.isAcceptableOrUnknown(data['live']!, _liveMeta),
      );
    } else if (isInserting) {
      context.missing(_liveMeta);
    }
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TeamShiftRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TeamShiftRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      employee: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}employee'],
      )!,
      start: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start'],
      )!,
      finish: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}finish'],
      ),
      startOffset: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_offset'],
      )!,
      endOffset: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_offset'],
      ),
      terms: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}terms'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      overtime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}overtime'],
      )!,
      breakMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}break_minutes'],
      )!,
      live: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}live'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
    );
  }

  @override
  $TeamShiftRowsTable createAlias(String alias) {
    return $TeamShiftRowsTable(attachedDatabase, alias);
  }
}

class TeamShiftRow extends DataClass implements Insertable<TeamShiftRow> {
  final int id;
  final int employee;
  final int start;
  final int? finish;
  final int startOffset;
  final int? endOffset;
  final String terms;
  final String category;
  final String note;
  final int overtime;
  final int breakMinutes;
  final bool live;
  final int revision;
  const TeamShiftRow({
    required this.id,
    required this.employee,
    required this.start,
    this.finish,
    required this.startOffset,
    this.endOffset,
    required this.terms,
    required this.category,
    required this.note,
    required this.overtime,
    required this.breakMinutes,
    required this.live,
    required this.revision,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['employee'] = Variable<int>(employee);
    map['start'] = Variable<int>(start);
    if (!nullToAbsent || finish != null) {
      map['finish'] = Variable<int>(finish);
    }
    map['start_offset'] = Variable<int>(startOffset);
    if (!nullToAbsent || endOffset != null) {
      map['end_offset'] = Variable<int>(endOffset);
    }
    map['terms'] = Variable<String>(terms);
    map['category'] = Variable<String>(category);
    map['note'] = Variable<String>(note);
    map['overtime'] = Variable<int>(overtime);
    map['break_minutes'] = Variable<int>(breakMinutes);
    map['live'] = Variable<bool>(live);
    map['revision'] = Variable<int>(revision);
    return map;
  }

  TeamShiftRowsCompanion toCompanion(bool nullToAbsent) {
    return TeamShiftRowsCompanion(
      id: Value(id),
      employee: Value(employee),
      start: Value(start),
      finish: finish == null && nullToAbsent
          ? const Value.absent()
          : Value(finish),
      startOffset: Value(startOffset),
      endOffset: endOffset == null && nullToAbsent
          ? const Value.absent()
          : Value(endOffset),
      terms: Value(terms),
      category: Value(category),
      note: Value(note),
      overtime: Value(overtime),
      breakMinutes: Value(breakMinutes),
      live: Value(live),
      revision: Value(revision),
    );
  }

  factory TeamShiftRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TeamShiftRow(
      id: serializer.fromJson<int>(json['id']),
      employee: serializer.fromJson<int>(json['employee']),
      start: serializer.fromJson<int>(json['start']),
      finish: serializer.fromJson<int?>(json['finish']),
      startOffset: serializer.fromJson<int>(json['startOffset']),
      endOffset: serializer.fromJson<int?>(json['endOffset']),
      terms: serializer.fromJson<String>(json['terms']),
      category: serializer.fromJson<String>(json['category']),
      note: serializer.fromJson<String>(json['note']),
      overtime: serializer.fromJson<int>(json['overtime']),
      breakMinutes: serializer.fromJson<int>(json['breakMinutes']),
      live: serializer.fromJson<bool>(json['live']),
      revision: serializer.fromJson<int>(json['revision']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'employee': serializer.toJson<int>(employee),
      'start': serializer.toJson<int>(start),
      'finish': serializer.toJson<int?>(finish),
      'startOffset': serializer.toJson<int>(startOffset),
      'endOffset': serializer.toJson<int?>(endOffset),
      'terms': serializer.toJson<String>(terms),
      'category': serializer.toJson<String>(category),
      'note': serializer.toJson<String>(note),
      'overtime': serializer.toJson<int>(overtime),
      'breakMinutes': serializer.toJson<int>(breakMinutes),
      'live': serializer.toJson<bool>(live),
      'revision': serializer.toJson<int>(revision),
    };
  }

  TeamShiftRow copyWith({
    int? id,
    int? employee,
    int? start,
    Value<int?> finish = const Value.absent(),
    int? startOffset,
    Value<int?> endOffset = const Value.absent(),
    String? terms,
    String? category,
    String? note,
    int? overtime,
    int? breakMinutes,
    bool? live,
    int? revision,
  }) => TeamShiftRow(
    id: id ?? this.id,
    employee: employee ?? this.employee,
    start: start ?? this.start,
    finish: finish.present ? finish.value : this.finish,
    startOffset: startOffset ?? this.startOffset,
    endOffset: endOffset.present ? endOffset.value : this.endOffset,
    terms: terms ?? this.terms,
    category: category ?? this.category,
    note: note ?? this.note,
    overtime: overtime ?? this.overtime,
    breakMinutes: breakMinutes ?? this.breakMinutes,
    live: live ?? this.live,
    revision: revision ?? this.revision,
  );
  TeamShiftRow copyWithCompanion(TeamShiftRowsCompanion data) {
    return TeamShiftRow(
      id: data.id.present ? data.id.value : this.id,
      employee: data.employee.present ? data.employee.value : this.employee,
      start: data.start.present ? data.start.value : this.start,
      finish: data.finish.present ? data.finish.value : this.finish,
      startOffset: data.startOffset.present
          ? data.startOffset.value
          : this.startOffset,
      endOffset: data.endOffset.present ? data.endOffset.value : this.endOffset,
      terms: data.terms.present ? data.terms.value : this.terms,
      category: data.category.present ? data.category.value : this.category,
      note: data.note.present ? data.note.value : this.note,
      overtime: data.overtime.present ? data.overtime.value : this.overtime,
      breakMinutes: data.breakMinutes.present
          ? data.breakMinutes.value
          : this.breakMinutes,
      live: data.live.present ? data.live.value : this.live,
      revision: data.revision.present ? data.revision.value : this.revision,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TeamShiftRow(')
          ..write('id: $id, ')
          ..write('employee: $employee, ')
          ..write('start: $start, ')
          ..write('finish: $finish, ')
          ..write('startOffset: $startOffset, ')
          ..write('endOffset: $endOffset, ')
          ..write('terms: $terms, ')
          ..write('category: $category, ')
          ..write('note: $note, ')
          ..write('overtime: $overtime, ')
          ..write('breakMinutes: $breakMinutes, ')
          ..write('live: $live, ')
          ..write('revision: $revision')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    employee,
    start,
    finish,
    startOffset,
    endOffset,
    terms,
    category,
    note,
    overtime,
    breakMinutes,
    live,
    revision,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TeamShiftRow &&
          other.id == this.id &&
          other.employee == this.employee &&
          other.start == this.start &&
          other.finish == this.finish &&
          other.startOffset == this.startOffset &&
          other.endOffset == this.endOffset &&
          other.terms == this.terms &&
          other.category == this.category &&
          other.note == this.note &&
          other.overtime == this.overtime &&
          other.breakMinutes == this.breakMinutes &&
          other.live == this.live &&
          other.revision == this.revision);
}

class TeamShiftRowsCompanion extends UpdateCompanion<TeamShiftRow> {
  final Value<int> id;
  final Value<int> employee;
  final Value<int> start;
  final Value<int?> finish;
  final Value<int> startOffset;
  final Value<int?> endOffset;
  final Value<String> terms;
  final Value<String> category;
  final Value<String> note;
  final Value<int> overtime;
  final Value<int> breakMinutes;
  final Value<bool> live;
  final Value<int> revision;
  const TeamShiftRowsCompanion({
    this.id = const Value.absent(),
    this.employee = const Value.absent(),
    this.start = const Value.absent(),
    this.finish = const Value.absent(),
    this.startOffset = const Value.absent(),
    this.endOffset = const Value.absent(),
    this.terms = const Value.absent(),
    this.category = const Value.absent(),
    this.note = const Value.absent(),
    this.overtime = const Value.absent(),
    this.breakMinutes = const Value.absent(),
    this.live = const Value.absent(),
    this.revision = const Value.absent(),
  });
  TeamShiftRowsCompanion.insert({
    this.id = const Value.absent(),
    required int employee,
    required int start,
    this.finish = const Value.absent(),
    required int startOffset,
    this.endOffset = const Value.absent(),
    required String terms,
    required String category,
    required String note,
    required int overtime,
    required int breakMinutes,
    required bool live,
    this.revision = const Value.absent(),
  }) : employee = Value(employee),
       start = Value(start),
       startOffset = Value(startOffset),
       terms = Value(terms),
       category = Value(category),
       note = Value(note),
       overtime = Value(overtime),
       breakMinutes = Value(breakMinutes),
       live = Value(live);
  static Insertable<TeamShiftRow> custom({
    Expression<int>? id,
    Expression<int>? employee,
    Expression<int>? start,
    Expression<int>? finish,
    Expression<int>? startOffset,
    Expression<int>? endOffset,
    Expression<String>? terms,
    Expression<String>? category,
    Expression<String>? note,
    Expression<int>? overtime,
    Expression<int>? breakMinutes,
    Expression<bool>? live,
    Expression<int>? revision,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (employee != null) 'employee': employee,
      if (start != null) 'start': start,
      if (finish != null) 'finish': finish,
      if (startOffset != null) 'start_offset': startOffset,
      if (endOffset != null) 'end_offset': endOffset,
      if (terms != null) 'terms': terms,
      if (category != null) 'category': category,
      if (note != null) 'note': note,
      if (overtime != null) 'overtime': overtime,
      if (breakMinutes != null) 'break_minutes': breakMinutes,
      if (live != null) 'live': live,
      if (revision != null) 'revision': revision,
    });
  }

  TeamShiftRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? employee,
    Value<int>? start,
    Value<int?>? finish,
    Value<int>? startOffset,
    Value<int?>? endOffset,
    Value<String>? terms,
    Value<String>? category,
    Value<String>? note,
    Value<int>? overtime,
    Value<int>? breakMinutes,
    Value<bool>? live,
    Value<int>? revision,
  }) {
    return TeamShiftRowsCompanion(
      id: id ?? this.id,
      employee: employee ?? this.employee,
      start: start ?? this.start,
      finish: finish ?? this.finish,
      startOffset: startOffset ?? this.startOffset,
      endOffset: endOffset ?? this.endOffset,
      terms: terms ?? this.terms,
      category: category ?? this.category,
      note: note ?? this.note,
      overtime: overtime ?? this.overtime,
      breakMinutes: breakMinutes ?? this.breakMinutes,
      live: live ?? this.live,
      revision: revision ?? this.revision,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (employee.present) {
      map['employee'] = Variable<int>(employee.value);
    }
    if (start.present) {
      map['start'] = Variable<int>(start.value);
    }
    if (finish.present) {
      map['finish'] = Variable<int>(finish.value);
    }
    if (startOffset.present) {
      map['start_offset'] = Variable<int>(startOffset.value);
    }
    if (endOffset.present) {
      map['end_offset'] = Variable<int>(endOffset.value);
    }
    if (terms.present) {
      map['terms'] = Variable<String>(terms.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (overtime.present) {
      map['overtime'] = Variable<int>(overtime.value);
    }
    if (breakMinutes.present) {
      map['break_minutes'] = Variable<int>(breakMinutes.value);
    }
    if (live.present) {
      map['live'] = Variable<bool>(live.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TeamShiftRowsCompanion(')
          ..write('id: $id, ')
          ..write('employee: $employee, ')
          ..write('start: $start, ')
          ..write('finish: $finish, ')
          ..write('startOffset: $startOffset, ')
          ..write('endOffset: $endOffset, ')
          ..write('terms: $terms, ')
          ..write('category: $category, ')
          ..write('note: $note, ')
          ..write('overtime: $overtime, ')
          ..write('breakMinutes: $breakMinutes, ')
          ..write('live: $live, ')
          ..write('revision: $revision')
          ..write(')'))
        .toString();
  }
}

class $TeamBreakRowsTable extends TeamBreakRows
    with TableInfo<$TeamBreakRowsTable, TeamBreakRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TeamBreakRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _shiftMeta = const VerificationMeta('shift');
  @override
  late final GeneratedColumn<int> shift = GeneratedColumn<int>(
    'shift',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES team_shift_rows(id)',
  );
  static const VerificationMeta _startMeta = const VerificationMeta('start');
  @override
  late final GeneratedColumn<int> start = GeneratedColumn<int>(
    'start',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finishMeta = const VerificationMeta('finish');
  @override
  late final GeneratedColumn<int> finish = GeneratedColumn<int>(
    'finish',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [shift, start, finish];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'team_break_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<TeamBreakRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('shift')) {
      context.handle(
        _shiftMeta,
        shift.isAcceptableOrUnknown(data['shift']!, _shiftMeta),
      );
    } else if (isInserting) {
      context.missing(_shiftMeta);
    }
    if (data.containsKey('start')) {
      context.handle(
        _startMeta,
        start.isAcceptableOrUnknown(data['start']!, _startMeta),
      );
    } else if (isInserting) {
      context.missing(_startMeta);
    }
    if (data.containsKey('finish')) {
      context.handle(
        _finishMeta,
        finish.isAcceptableOrUnknown(data['finish']!, _finishMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {shift, start};
  @override
  TeamBreakRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TeamBreakRow(
      shift: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}shift'],
      )!,
      start: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start'],
      )!,
      finish: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}finish'],
      ),
    );
  }

  @override
  $TeamBreakRowsTable createAlias(String alias) {
    return $TeamBreakRowsTable(attachedDatabase, alias);
  }
}

class TeamBreakRow extends DataClass implements Insertable<TeamBreakRow> {
  final int shift;
  final int start;
  final int? finish;
  const TeamBreakRow({required this.shift, required this.start, this.finish});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['shift'] = Variable<int>(shift);
    map['start'] = Variable<int>(start);
    if (!nullToAbsent || finish != null) {
      map['finish'] = Variable<int>(finish);
    }
    return map;
  }

  TeamBreakRowsCompanion toCompanion(bool nullToAbsent) {
    return TeamBreakRowsCompanion(
      shift: Value(shift),
      start: Value(start),
      finish: finish == null && nullToAbsent
          ? const Value.absent()
          : Value(finish),
    );
  }

  factory TeamBreakRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TeamBreakRow(
      shift: serializer.fromJson<int>(json['shift']),
      start: serializer.fromJson<int>(json['start']),
      finish: serializer.fromJson<int?>(json['finish']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'shift': serializer.toJson<int>(shift),
      'start': serializer.toJson<int>(start),
      'finish': serializer.toJson<int?>(finish),
    };
  }

  TeamBreakRow copyWith({
    int? shift,
    int? start,
    Value<int?> finish = const Value.absent(),
  }) => TeamBreakRow(
    shift: shift ?? this.shift,
    start: start ?? this.start,
    finish: finish.present ? finish.value : this.finish,
  );
  TeamBreakRow copyWithCompanion(TeamBreakRowsCompanion data) {
    return TeamBreakRow(
      shift: data.shift.present ? data.shift.value : this.shift,
      start: data.start.present ? data.start.value : this.start,
      finish: data.finish.present ? data.finish.value : this.finish,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TeamBreakRow(')
          ..write('shift: $shift, ')
          ..write('start: $start, ')
          ..write('finish: $finish')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(shift, start, finish);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TeamBreakRow &&
          other.shift == this.shift &&
          other.start == this.start &&
          other.finish == this.finish);
}

class TeamBreakRowsCompanion extends UpdateCompanion<TeamBreakRow> {
  final Value<int> shift;
  final Value<int> start;
  final Value<int?> finish;
  final Value<int> rowid;
  const TeamBreakRowsCompanion({
    this.shift = const Value.absent(),
    this.start = const Value.absent(),
    this.finish = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TeamBreakRowsCompanion.insert({
    required int shift,
    required int start,
    this.finish = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : shift = Value(shift),
       start = Value(start);
  static Insertable<TeamBreakRow> custom({
    Expression<int>? shift,
    Expression<int>? start,
    Expression<int>? finish,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (shift != null) 'shift': shift,
      if (start != null) 'start': start,
      if (finish != null) 'finish': finish,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TeamBreakRowsCompanion copyWith({
    Value<int>? shift,
    Value<int>? start,
    Value<int?>? finish,
    Value<int>? rowid,
  }) {
    return TeamBreakRowsCompanion(
      shift: shift ?? this.shift,
      start: start ?? this.start,
      finish: finish ?? this.finish,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (shift.present) {
      map['shift'] = Variable<int>(shift.value);
    }
    if (start.present) {
      map['start'] = Variable<int>(start.value);
    }
    if (finish.present) {
      map['finish'] = Variable<int>(finish.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TeamBreakRowsCompanion(')
          ..write('shift: $shift, ')
          ..write('start: $start, ')
          ..write('finish: $finish, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShiftChangeRowsTable extends ShiftChangeRows
    with TableInfo<$ShiftChangeRowsTable, ShiftChangeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShiftChangeRowsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _shiftMeta = const VerificationMeta('shift');
  @override
  late final GeneratedColumn<int> shift = GeneratedColumn<int>(
    'shift',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _changedMeta = const VerificationMeta(
    'changed',
  );
  @override
  late final GeneratedColumn<int> changed = GeneratedColumn<int>(
    'changed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _previousMeta = const VerificationMeta(
    'previous',
  );
  @override
  late final GeneratedColumn<String> previous = GeneratedColumn<String>(
    'previous',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, shift, changed, previous];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shift_change_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShiftChangeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('shift')) {
      context.handle(
        _shiftMeta,
        shift.isAcceptableOrUnknown(data['shift']!, _shiftMeta),
      );
    } else if (isInserting) {
      context.missing(_shiftMeta);
    }
    if (data.containsKey('changed')) {
      context.handle(
        _changedMeta,
        changed.isAcceptableOrUnknown(data['changed']!, _changedMeta),
      );
    } else if (isInserting) {
      context.missing(_changedMeta);
    }
    if (data.containsKey('previous')) {
      context.handle(
        _previousMeta,
        previous.isAcceptableOrUnknown(data['previous']!, _previousMeta),
      );
    } else if (isInserting) {
      context.missing(_previousMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ShiftChangeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShiftChangeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      shift: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}shift'],
      )!,
      changed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed'],
      )!,
      previous: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}previous'],
      )!,
    );
  }

  @override
  $ShiftChangeRowsTable createAlias(String alias) {
    return $ShiftChangeRowsTable(attachedDatabase, alias);
  }
}

class ShiftChangeRow extends DataClass implements Insertable<ShiftChangeRow> {
  final int id;
  final int shift;
  final int changed;
  final String previous;
  const ShiftChangeRow({
    required this.id,
    required this.shift,
    required this.changed,
    required this.previous,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['shift'] = Variable<int>(shift);
    map['changed'] = Variable<int>(changed);
    map['previous'] = Variable<String>(previous);
    return map;
  }

  ShiftChangeRowsCompanion toCompanion(bool nullToAbsent) {
    return ShiftChangeRowsCompanion(
      id: Value(id),
      shift: Value(shift),
      changed: Value(changed),
      previous: Value(previous),
    );
  }

  factory ShiftChangeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShiftChangeRow(
      id: serializer.fromJson<int>(json['id']),
      shift: serializer.fromJson<int>(json['shift']),
      changed: serializer.fromJson<int>(json['changed']),
      previous: serializer.fromJson<String>(json['previous']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'shift': serializer.toJson<int>(shift),
      'changed': serializer.toJson<int>(changed),
      'previous': serializer.toJson<String>(previous),
    };
  }

  ShiftChangeRow copyWith({
    int? id,
    int? shift,
    int? changed,
    String? previous,
  }) => ShiftChangeRow(
    id: id ?? this.id,
    shift: shift ?? this.shift,
    changed: changed ?? this.changed,
    previous: previous ?? this.previous,
  );
  ShiftChangeRow copyWithCompanion(ShiftChangeRowsCompanion data) {
    return ShiftChangeRow(
      id: data.id.present ? data.id.value : this.id,
      shift: data.shift.present ? data.shift.value : this.shift,
      changed: data.changed.present ? data.changed.value : this.changed,
      previous: data.previous.present ? data.previous.value : this.previous,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShiftChangeRow(')
          ..write('id: $id, ')
          ..write('shift: $shift, ')
          ..write('changed: $changed, ')
          ..write('previous: $previous')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, shift, changed, previous);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShiftChangeRow &&
          other.id == this.id &&
          other.shift == this.shift &&
          other.changed == this.changed &&
          other.previous == this.previous);
}

class ShiftChangeRowsCompanion extends UpdateCompanion<ShiftChangeRow> {
  final Value<int> id;
  final Value<int> shift;
  final Value<int> changed;
  final Value<String> previous;
  const ShiftChangeRowsCompanion({
    this.id = const Value.absent(),
    this.shift = const Value.absent(),
    this.changed = const Value.absent(),
    this.previous = const Value.absent(),
  });
  ShiftChangeRowsCompanion.insert({
    this.id = const Value.absent(),
    required int shift,
    required int changed,
    required String previous,
  }) : shift = Value(shift),
       changed = Value(changed),
       previous = Value(previous);
  static Insertable<ShiftChangeRow> custom({
    Expression<int>? id,
    Expression<int>? shift,
    Expression<int>? changed,
    Expression<String>? previous,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (shift != null) 'shift': shift,
      if (changed != null) 'changed': changed,
      if (previous != null) 'previous': previous,
    });
  }

  ShiftChangeRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? shift,
    Value<int>? changed,
    Value<String>? previous,
  }) {
    return ShiftChangeRowsCompanion(
      id: id ?? this.id,
      shift: shift ?? this.shift,
      changed: changed ?? this.changed,
      previous: previous ?? this.previous,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (shift.present) {
      map['shift'] = Variable<int>(shift.value);
    }
    if (changed.present) {
      map['changed'] = Variable<int>(changed.value);
    }
    if (previous.present) {
      map['previous'] = Variable<String>(previous.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShiftChangeRowsCompanion(')
          ..write('id: $id, ')
          ..write('shift: $shift, ')
          ..write('changed: $changed, ')
          ..write('previous: $previous')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ShiftRowsTable shiftRows = $ShiftRowsTable(this);
  late final $ActivePunchRowsTable activePunchRows = $ActivePunchRowsTable(
    this,
  );
  late final $SettingsRowsTable settingsRows = $SettingsRowsTable(this);
  late final $BusinessRowsTable businessRows = $BusinessRowsTable(this);
  late final $EmployeeRowsTable employeeRows = $EmployeeRowsTable(this);
  late final $EmployeeRateRowsTable employeeRateRows = $EmployeeRateRowsTable(
    this,
  );
  late final $TeamShiftRowsTable teamShiftRows = $TeamShiftRowsTable(this);
  late final $TeamBreakRowsTable teamBreakRows = $TeamBreakRowsTable(this);
  late final $ShiftChangeRowsTable shiftChangeRows = $ShiftChangeRowsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    shiftRows,
    activePunchRows,
    settingsRows,
    businessRows,
    employeeRows,
    employeeRateRows,
    teamShiftRows,
    teamBreakRows,
    shiftChangeRows,
  ];
}

typedef $$ShiftRowsTableCreateCompanionBuilder =
    ShiftRowsCompanion Function({
      required String id,
      required DateTime startAt,
      required DateTime endAt,
      required String category,
      Value<int> breakSeconds,
      Value<String> payJson,
      Value<String> company,
      Value<String> note,
      Value<int> overtimeMinutes,
      required String source,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$ShiftRowsTableUpdateCompanionBuilder =
    ShiftRowsCompanion Function({
      Value<String> id,
      Value<DateTime> startAt,
      Value<DateTime> endAt,
      Value<String> category,
      Value<int> breakSeconds,
      Value<String> payJson,
      Value<String> company,
      Value<String> note,
      Value<int> overtimeMinutes,
      Value<String> source,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$ShiftRowsTableFilterComposer
    extends Composer<_$AppDatabase, $ShiftRowsTable> {
  $$ShiftRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get breakSeconds => $composableBuilder(
    column: $table.breakSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payJson => $composableBuilder(
    column: $table.payJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get company => $composableBuilder(
    column: $table.company,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get overtimeMinutes => $composableBuilder(
    column: $table.overtimeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ShiftRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $ShiftRowsTable> {
  $$ShiftRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get breakSeconds => $composableBuilder(
    column: $table.breakSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payJson => $composableBuilder(
    column: $table.payJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get company => $composableBuilder(
    column: $table.company,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get overtimeMinutes => $composableBuilder(
    column: $table.overtimeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ShiftRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShiftRowsTable> {
  $$ShiftRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startAt =>
      $composableBuilder(column: $table.startAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endAt =>
      $composableBuilder(column: $table.endAt, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get breakSeconds => $composableBuilder(
    column: $table.breakSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payJson =>
      $composableBuilder(column: $table.payJson, builder: (column) => column);

  GeneratedColumn<String> get company =>
      $composableBuilder(column: $table.company, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get overtimeMinutes => $composableBuilder(
    column: $table.overtimeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ShiftRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShiftRowsTable,
          ShiftRow,
          $$ShiftRowsTableFilterComposer,
          $$ShiftRowsTableOrderingComposer,
          $$ShiftRowsTableAnnotationComposer,
          $$ShiftRowsTableCreateCompanionBuilder,
          $$ShiftRowsTableUpdateCompanionBuilder,
          (ShiftRow, BaseReferences<_$AppDatabase, $ShiftRowsTable, ShiftRow>),
          ShiftRow,
          PrefetchHooks Function()
        > {
  $$ShiftRowsTableTableManager(_$AppDatabase db, $ShiftRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShiftRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShiftRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShiftRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> startAt = const Value.absent(),
                Value<DateTime> endAt = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> breakSeconds = const Value.absent(),
                Value<String> payJson = const Value.absent(),
                Value<String> company = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int> overtimeMinutes = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShiftRowsCompanion(
                id: id,
                startAt: startAt,
                endAt: endAt,
                category: category,
                breakSeconds: breakSeconds,
                payJson: payJson,
                company: company,
                note: note,
                overtimeMinutes: overtimeMinutes,
                source: source,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime startAt,
                required DateTime endAt,
                required String category,
                Value<int> breakSeconds = const Value.absent(),
                Value<String> payJson = const Value.absent(),
                Value<String> company = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int> overtimeMinutes = const Value.absent(),
                required String source,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ShiftRowsCompanion.insert(
                id: id,
                startAt: startAt,
                endAt: endAt,
                category: category,
                breakSeconds: breakSeconds,
                payJson: payJson,
                company: company,
                note: note,
                overtimeMinutes: overtimeMinutes,
                source: source,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ShiftRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShiftRowsTable,
      ShiftRow,
      $$ShiftRowsTableFilterComposer,
      $$ShiftRowsTableOrderingComposer,
      $$ShiftRowsTableAnnotationComposer,
      $$ShiftRowsTableCreateCompanionBuilder,
      $$ShiftRowsTableUpdateCompanionBuilder,
      (ShiftRow, BaseReferences<_$AppDatabase, $ShiftRowsTable, ShiftRow>),
      ShiftRow,
      PrefetchHooks Function()
    >;
typedef $$ActivePunchRowsTableCreateCompanionBuilder =
    ActivePunchRowsCompanion Function({
      Value<DateTime?> pausedAt,
      Value<int> id,
      required DateTime startedAt,
      required String category,
      Value<int> breakSeconds,
      Value<String> payJson,
      Value<String> company,
      Value<String> note,
    });
typedef $$ActivePunchRowsTableUpdateCompanionBuilder =
    ActivePunchRowsCompanion Function({
      Value<DateTime?> pausedAt,
      Value<int> id,
      Value<DateTime> startedAt,
      Value<String> category,
      Value<int> breakSeconds,
      Value<String> payJson,
      Value<String> company,
      Value<String> note,
    });

class $$ActivePunchRowsTableFilterComposer
    extends Composer<_$AppDatabase, $ActivePunchRowsTable> {
  $$ActivePunchRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get pausedAt => $composableBuilder(
    column: $table.pausedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get breakSeconds => $composableBuilder(
    column: $table.breakSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payJson => $composableBuilder(
    column: $table.payJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get company => $composableBuilder(
    column: $table.company,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ActivePunchRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $ActivePunchRowsTable> {
  $$ActivePunchRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get pausedAt => $composableBuilder(
    column: $table.pausedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get breakSeconds => $composableBuilder(
    column: $table.breakSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payJson => $composableBuilder(
    column: $table.payJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get company => $composableBuilder(
    column: $table.company,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ActivePunchRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActivePunchRowsTable> {
  $$ActivePunchRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get pausedAt =>
      $composableBuilder(column: $table.pausedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get breakSeconds => $composableBuilder(
    column: $table.breakSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payJson =>
      $composableBuilder(column: $table.payJson, builder: (column) => column);

  GeneratedColumn<String> get company =>
      $composableBuilder(column: $table.company, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$ActivePunchRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActivePunchRowsTable,
          ActivePunchRow,
          $$ActivePunchRowsTableFilterComposer,
          $$ActivePunchRowsTableOrderingComposer,
          $$ActivePunchRowsTableAnnotationComposer,
          $$ActivePunchRowsTableCreateCompanionBuilder,
          $$ActivePunchRowsTableUpdateCompanionBuilder,
          (
            ActivePunchRow,
            BaseReferences<
              _$AppDatabase,
              $ActivePunchRowsTable,
              ActivePunchRow
            >,
          ),
          ActivePunchRow,
          PrefetchHooks Function()
        > {
  $$ActivePunchRowsTableTableManager(
    _$AppDatabase db,
    $ActivePunchRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActivePunchRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActivePunchRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActivePunchRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime?> pausedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> breakSeconds = const Value.absent(),
                Value<String> payJson = const Value.absent(),
                Value<String> company = const Value.absent(),
                Value<String> note = const Value.absent(),
              }) => ActivePunchRowsCompanion(
                pausedAt: pausedAt,
                id: id,
                startedAt: startedAt,
                category: category,
                breakSeconds: breakSeconds,
                payJson: payJson,
                company: company,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<DateTime?> pausedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required DateTime startedAt,
                required String category,
                Value<int> breakSeconds = const Value.absent(),
                Value<String> payJson = const Value.absent(),
                Value<String> company = const Value.absent(),
                Value<String> note = const Value.absent(),
              }) => ActivePunchRowsCompanion.insert(
                pausedAt: pausedAt,
                id: id,
                startedAt: startedAt,
                category: category,
                breakSeconds: breakSeconds,
                payJson: payJson,
                company: company,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ActivePunchRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActivePunchRowsTable,
      ActivePunchRow,
      $$ActivePunchRowsTableFilterComposer,
      $$ActivePunchRowsTableOrderingComposer,
      $$ActivePunchRowsTableAnnotationComposer,
      $$ActivePunchRowsTableCreateCompanionBuilder,
      $$ActivePunchRowsTableUpdateCompanionBuilder,
      (
        ActivePunchRow,
        BaseReferences<_$AppDatabase, $ActivePunchRowsTable, ActivePunchRow>,
      ),
      ActivePunchRow,
      PrefetchHooks Function()
    >;
typedef $$SettingsRowsTableCreateCompanionBuilder =
    SettingsRowsCompanion Function({
      Value<int> id,
      Value<double> hourlyRateEur,
      Value<String> roundingMode,
      Value<int> roundingIntervalMinutes,
      Value<int> roundingThresholdMinutes,
      Value<String> languageCode,
      Value<bool> agbAccepted,
      Value<bool> privacyAccepted,
      Value<bool> permissionsAccepted,
      Value<bool> microphoneEnabled,
      Value<DateTime?> consentAcceptedAt,
      Value<String> profileJson,
      Value<bool> tourCompleted,
    });
typedef $$SettingsRowsTableUpdateCompanionBuilder =
    SettingsRowsCompanion Function({
      Value<int> id,
      Value<double> hourlyRateEur,
      Value<String> roundingMode,
      Value<int> roundingIntervalMinutes,
      Value<int> roundingThresholdMinutes,
      Value<String> languageCode,
      Value<bool> agbAccepted,
      Value<bool> privacyAccepted,
      Value<bool> permissionsAccepted,
      Value<bool> microphoneEnabled,
      Value<DateTime?> consentAcceptedAt,
      Value<String> profileJson,
      Value<bool> tourCompleted,
    });

class $$SettingsRowsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsRowsTable> {
  $$SettingsRowsTableFilterComposer({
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

  ColumnFilters<double> get hourlyRateEur => $composableBuilder(
    column: $table.hourlyRateEur,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roundingMode => $composableBuilder(
    column: $table.roundingMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get roundingIntervalMinutes => $composableBuilder(
    column: $table.roundingIntervalMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get roundingThresholdMinutes => $composableBuilder(
    column: $table.roundingThresholdMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get agbAccepted => $composableBuilder(
    column: $table.agbAccepted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get privacyAccepted => $composableBuilder(
    column: $table.privacyAccepted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get permissionsAccepted => $composableBuilder(
    column: $table.permissionsAccepted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get microphoneEnabled => $composableBuilder(
    column: $table.microphoneEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get consentAcceptedAt => $composableBuilder(
    column: $table.consentAcceptedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profileJson => $composableBuilder(
    column: $table.profileJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get tourCompleted => $composableBuilder(
    column: $table.tourCompleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsRowsTable> {
  $$SettingsRowsTableOrderingComposer({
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

  ColumnOrderings<double> get hourlyRateEur => $composableBuilder(
    column: $table.hourlyRateEur,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roundingMode => $composableBuilder(
    column: $table.roundingMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get roundingIntervalMinutes => $composableBuilder(
    column: $table.roundingIntervalMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get roundingThresholdMinutes => $composableBuilder(
    column: $table.roundingThresholdMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get agbAccepted => $composableBuilder(
    column: $table.agbAccepted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get privacyAccepted => $composableBuilder(
    column: $table.privacyAccepted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get permissionsAccepted => $composableBuilder(
    column: $table.permissionsAccepted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get microphoneEnabled => $composableBuilder(
    column: $table.microphoneEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get consentAcceptedAt => $composableBuilder(
    column: $table.consentAcceptedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileJson => $composableBuilder(
    column: $table.profileJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get tourCompleted => $composableBuilder(
    column: $table.tourCompleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsRowsTable> {
  $$SettingsRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get hourlyRateEur => $composableBuilder(
    column: $table.hourlyRateEur,
    builder: (column) => column,
  );

  GeneratedColumn<String> get roundingMode => $composableBuilder(
    column: $table.roundingMode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get roundingIntervalMinutes => $composableBuilder(
    column: $table.roundingIntervalMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get roundingThresholdMinutes => $composableBuilder(
    column: $table.roundingThresholdMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get agbAccepted => $composableBuilder(
    column: $table.agbAccepted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get privacyAccepted => $composableBuilder(
    column: $table.privacyAccepted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get permissionsAccepted => $composableBuilder(
    column: $table.permissionsAccepted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get microphoneEnabled => $composableBuilder(
    column: $table.microphoneEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get consentAcceptedAt => $composableBuilder(
    column: $table.consentAcceptedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get profileJson => $composableBuilder(
    column: $table.profileJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get tourCompleted => $composableBuilder(
    column: $table.tourCompleted,
    builder: (column) => column,
  );
}

class $$SettingsRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsRowsTable,
          SettingsRow,
          $$SettingsRowsTableFilterComposer,
          $$SettingsRowsTableOrderingComposer,
          $$SettingsRowsTableAnnotationComposer,
          $$SettingsRowsTableCreateCompanionBuilder,
          $$SettingsRowsTableUpdateCompanionBuilder,
          (
            SettingsRow,
            BaseReferences<_$AppDatabase, $SettingsRowsTable, SettingsRow>,
          ),
          SettingsRow,
          PrefetchHooks Function()
        > {
  $$SettingsRowsTableTableManager(_$AppDatabase db, $SettingsRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<double> hourlyRateEur = const Value.absent(),
                Value<String> roundingMode = const Value.absent(),
                Value<int> roundingIntervalMinutes = const Value.absent(),
                Value<int> roundingThresholdMinutes = const Value.absent(),
                Value<String> languageCode = const Value.absent(),
                Value<bool> agbAccepted = const Value.absent(),
                Value<bool> privacyAccepted = const Value.absent(),
                Value<bool> permissionsAccepted = const Value.absent(),
                Value<bool> microphoneEnabled = const Value.absent(),
                Value<DateTime?> consentAcceptedAt = const Value.absent(),
                Value<String> profileJson = const Value.absent(),
                Value<bool> tourCompleted = const Value.absent(),
              }) => SettingsRowsCompanion(
                id: id,
                hourlyRateEur: hourlyRateEur,
                roundingMode: roundingMode,
                roundingIntervalMinutes: roundingIntervalMinutes,
                roundingThresholdMinutes: roundingThresholdMinutes,
                languageCode: languageCode,
                agbAccepted: agbAccepted,
                privacyAccepted: privacyAccepted,
                permissionsAccepted: permissionsAccepted,
                microphoneEnabled: microphoneEnabled,
                consentAcceptedAt: consentAcceptedAt,
                profileJson: profileJson,
                tourCompleted: tourCompleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<double> hourlyRateEur = const Value.absent(),
                Value<String> roundingMode = const Value.absent(),
                Value<int> roundingIntervalMinutes = const Value.absent(),
                Value<int> roundingThresholdMinutes = const Value.absent(),
                Value<String> languageCode = const Value.absent(),
                Value<bool> agbAccepted = const Value.absent(),
                Value<bool> privacyAccepted = const Value.absent(),
                Value<bool> permissionsAccepted = const Value.absent(),
                Value<bool> microphoneEnabled = const Value.absent(),
                Value<DateTime?> consentAcceptedAt = const Value.absent(),
                Value<String> profileJson = const Value.absent(),
                Value<bool> tourCompleted = const Value.absent(),
              }) => SettingsRowsCompanion.insert(
                id: id,
                hourlyRateEur: hourlyRateEur,
                roundingMode: roundingMode,
                roundingIntervalMinutes: roundingIntervalMinutes,
                roundingThresholdMinutes: roundingThresholdMinutes,
                languageCode: languageCode,
                agbAccepted: agbAccepted,
                privacyAccepted: privacyAccepted,
                permissionsAccepted: permissionsAccepted,
                microphoneEnabled: microphoneEnabled,
                consentAcceptedAt: consentAcceptedAt,
                profileJson: profileJson,
                tourCompleted: tourCompleted,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsRowsTable,
      SettingsRow,
      $$SettingsRowsTableFilterComposer,
      $$SettingsRowsTableOrderingComposer,
      $$SettingsRowsTableAnnotationComposer,
      $$SettingsRowsTableCreateCompanionBuilder,
      $$SettingsRowsTableUpdateCompanionBuilder,
      (
        SettingsRow,
        BaseReferences<_$AppDatabase, $SettingsRowsTable, SettingsRow>,
      ),
      SettingsRow,
      PrefetchHooks Function()
    >;
typedef $$BusinessRowsTableCreateCompanionBuilder =
    BusinessRowsCompanion Function({
      Value<int> id,
      required bool enabled,
      required String config,
    });
typedef $$BusinessRowsTableUpdateCompanionBuilder =
    BusinessRowsCompanion Function({
      Value<int> id,
      Value<bool> enabled,
      Value<String> config,
    });

class $$BusinessRowsTableFilterComposer
    extends Composer<_$AppDatabase, $BusinessRowsTable> {
  $$BusinessRowsTableFilterComposer({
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

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get config => $composableBuilder(
    column: $table.config,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BusinessRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $BusinessRowsTable> {
  $$BusinessRowsTableOrderingComposer({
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

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get config => $composableBuilder(
    column: $table.config,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BusinessRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BusinessRowsTable> {
  $$BusinessRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<String> get config =>
      $composableBuilder(column: $table.config, builder: (column) => column);
}

class $$BusinessRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BusinessRowsTable,
          BusinessRow,
          $$BusinessRowsTableFilterComposer,
          $$BusinessRowsTableOrderingComposer,
          $$BusinessRowsTableAnnotationComposer,
          $$BusinessRowsTableCreateCompanionBuilder,
          $$BusinessRowsTableUpdateCompanionBuilder,
          (
            BusinessRow,
            BaseReferences<_$AppDatabase, $BusinessRowsTable, BusinessRow>,
          ),
          BusinessRow,
          PrefetchHooks Function()
        > {
  $$BusinessRowsTableTableManager(_$AppDatabase db, $BusinessRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BusinessRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BusinessRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BusinessRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<String> config = const Value.absent(),
              }) => BusinessRowsCompanion(
                id: id,
                enabled: enabled,
                config: config,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required bool enabled,
                required String config,
              }) => BusinessRowsCompanion.insert(
                id: id,
                enabled: enabled,
                config: config,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BusinessRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BusinessRowsTable,
      BusinessRow,
      $$BusinessRowsTableFilterComposer,
      $$BusinessRowsTableOrderingComposer,
      $$BusinessRowsTableAnnotationComposer,
      $$BusinessRowsTableCreateCompanionBuilder,
      $$BusinessRowsTableUpdateCompanionBuilder,
      (
        BusinessRow,
        BaseReferences<_$AppDatabase, $BusinessRowsTable, BusinessRow>,
      ),
      BusinessRow,
      PrefetchHooks Function()
    >;
typedef $$EmployeeRowsTableCreateCompanionBuilder =
    EmployeeRowsCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> number,
      required String details,
      Value<bool> archived,
    });
typedef $$EmployeeRowsTableUpdateCompanionBuilder =
    EmployeeRowsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> number,
      Value<String> details,
      Value<bool> archived,
    });

final class $$EmployeeRowsTableReferences
    extends BaseReferences<_$AppDatabase, $EmployeeRowsTable, EmployeeRow> {
  $$EmployeeRowsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$EmployeeRateRowsTable, List<EmployeeRateRow>>
  _employeeRateRowsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.employeeRateRows,
    aliasName: $_aliasNameGenerator(
      db.employeeRows.id,
      db.employeeRateRows.employee,
    ),
  );

  $$EmployeeRateRowsTableProcessedTableManager get employeeRateRowsRefs {
    final manager = $$EmployeeRateRowsTableTableManager(
      $_db,
      $_db.employeeRateRows,
    ).filter((f) => f.employee.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _employeeRateRowsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TeamShiftRowsTable, List<TeamShiftRow>>
  _teamShiftRowsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.teamShiftRows,
    aliasName: $_aliasNameGenerator(
      db.employeeRows.id,
      db.teamShiftRows.employee,
    ),
  );

  $$TeamShiftRowsTableProcessedTableManager get teamShiftRowsRefs {
    final manager = $$TeamShiftRowsTableTableManager(
      $_db,
      $_db.teamShiftRows,
    ).filter((f) => f.employee.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_teamShiftRowsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EmployeeRowsTableFilterComposer
    extends Composer<_$AppDatabase, $EmployeeRowsTable> {
  $$EmployeeRowsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> employeeRateRowsRefs(
    Expression<bool> Function($$EmployeeRateRowsTableFilterComposer f) f,
  ) {
    final $$EmployeeRateRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.employeeRateRows,
      getReferencedColumn: (t) => t.employee,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeeRateRowsTableFilterComposer(
            $db: $db,
            $table: $db.employeeRateRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> teamShiftRowsRefs(
    Expression<bool> Function($$TeamShiftRowsTableFilterComposer f) f,
  ) {
    final $$TeamShiftRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.teamShiftRows,
      getReferencedColumn: (t) => t.employee,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TeamShiftRowsTableFilterComposer(
            $db: $db,
            $table: $db.teamShiftRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EmployeeRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $EmployeeRowsTable> {
  $$EmployeeRowsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EmployeeRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EmployeeRowsTable> {
  $$EmployeeRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => column);

  GeneratedColumn<bool> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);

  Expression<T> employeeRateRowsRefs<T extends Object>(
    Expression<T> Function($$EmployeeRateRowsTableAnnotationComposer a) f,
  ) {
    final $$EmployeeRateRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.employeeRateRows,
      getReferencedColumn: (t) => t.employee,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeeRateRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.employeeRateRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> teamShiftRowsRefs<T extends Object>(
    Expression<T> Function($$TeamShiftRowsTableAnnotationComposer a) f,
  ) {
    final $$TeamShiftRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.teamShiftRows,
      getReferencedColumn: (t) => t.employee,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TeamShiftRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.teamShiftRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EmployeeRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EmployeeRowsTable,
          EmployeeRow,
          $$EmployeeRowsTableFilterComposer,
          $$EmployeeRowsTableOrderingComposer,
          $$EmployeeRowsTableAnnotationComposer,
          $$EmployeeRowsTableCreateCompanionBuilder,
          $$EmployeeRowsTableUpdateCompanionBuilder,
          (EmployeeRow, $$EmployeeRowsTableReferences),
          EmployeeRow,
          PrefetchHooks Function({
            bool employeeRateRowsRefs,
            bool teamShiftRowsRefs,
          })
        > {
  $$EmployeeRowsTableTableManager(_$AppDatabase db, $EmployeeRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EmployeeRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EmployeeRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EmployeeRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> number = const Value.absent(),
                Value<String> details = const Value.absent(),
                Value<bool> archived = const Value.absent(),
              }) => EmployeeRowsCompanion(
                id: id,
                name: name,
                number: number,
                details: details,
                archived: archived,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> number = const Value.absent(),
                required String details,
                Value<bool> archived = const Value.absent(),
              }) => EmployeeRowsCompanion.insert(
                id: id,
                name: name,
                number: number,
                details: details,
                archived: archived,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$EmployeeRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({employeeRateRowsRefs = false, teamShiftRowsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (employeeRateRowsRefs) db.employeeRateRows,
                    if (teamShiftRowsRefs) db.teamShiftRows,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (employeeRateRowsRefs)
                        await $_getPrefetchedData<
                          EmployeeRow,
                          $EmployeeRowsTable,
                          EmployeeRateRow
                        >(
                          currentTable: table,
                          referencedTable: $$EmployeeRowsTableReferences
                              ._employeeRateRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EmployeeRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).employeeRateRowsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.employee == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (teamShiftRowsRefs)
                        await $_getPrefetchedData<
                          EmployeeRow,
                          $EmployeeRowsTable,
                          TeamShiftRow
                        >(
                          currentTable: table,
                          referencedTable: $$EmployeeRowsTableReferences
                              ._teamShiftRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EmployeeRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).teamShiftRowsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.employee == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$EmployeeRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EmployeeRowsTable,
      EmployeeRow,
      $$EmployeeRowsTableFilterComposer,
      $$EmployeeRowsTableOrderingComposer,
      $$EmployeeRowsTableAnnotationComposer,
      $$EmployeeRowsTableCreateCompanionBuilder,
      $$EmployeeRowsTableUpdateCompanionBuilder,
      (EmployeeRow, $$EmployeeRowsTableReferences),
      EmployeeRow,
      PrefetchHooks Function({
        bool employeeRateRowsRefs,
        bool teamShiftRowsRefs,
      })
    >;
typedef $$EmployeeRateRowsTableCreateCompanionBuilder =
    EmployeeRateRowsCompanion Function({
      required int employee,
      required int since,
      required String terms,
      Value<int> rowid,
    });
typedef $$EmployeeRateRowsTableUpdateCompanionBuilder =
    EmployeeRateRowsCompanion Function({
      Value<int> employee,
      Value<int> since,
      Value<String> terms,
      Value<int> rowid,
    });

final class $$EmployeeRateRowsTableReferences
    extends
        BaseReferences<_$AppDatabase, $EmployeeRateRowsTable, EmployeeRateRow> {
  $$EmployeeRateRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EmployeeRowsTable _employeeTable(_$AppDatabase db) =>
      db.employeeRows.createAlias(
        $_aliasNameGenerator(db.employeeRateRows.employee, db.employeeRows.id),
      );

  $$EmployeeRowsTableProcessedTableManager get employee {
    final $_column = $_itemColumn<int>('employee')!;

    final manager = $$EmployeeRowsTableTableManager(
      $_db,
      $_db.employeeRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_employeeTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EmployeeRateRowsTableFilterComposer
    extends Composer<_$AppDatabase, $EmployeeRateRowsTable> {
  $$EmployeeRateRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get since => $composableBuilder(
    column: $table.since,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get terms => $composableBuilder(
    column: $table.terms,
    builder: (column) => ColumnFilters(column),
  );

  $$EmployeeRowsTableFilterComposer get employee {
    final $$EmployeeRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employee,
      referencedTable: $db.employeeRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeeRowsTableFilterComposer(
            $db: $db,
            $table: $db.employeeRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EmployeeRateRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $EmployeeRateRowsTable> {
  $$EmployeeRateRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get since => $composableBuilder(
    column: $table.since,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get terms => $composableBuilder(
    column: $table.terms,
    builder: (column) => ColumnOrderings(column),
  );

  $$EmployeeRowsTableOrderingComposer get employee {
    final $$EmployeeRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employee,
      referencedTable: $db.employeeRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeeRowsTableOrderingComposer(
            $db: $db,
            $table: $db.employeeRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EmployeeRateRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EmployeeRateRowsTable> {
  $$EmployeeRateRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get since =>
      $composableBuilder(column: $table.since, builder: (column) => column);

  GeneratedColumn<String> get terms =>
      $composableBuilder(column: $table.terms, builder: (column) => column);

  $$EmployeeRowsTableAnnotationComposer get employee {
    final $$EmployeeRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employee,
      referencedTable: $db.employeeRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeeRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.employeeRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EmployeeRateRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EmployeeRateRowsTable,
          EmployeeRateRow,
          $$EmployeeRateRowsTableFilterComposer,
          $$EmployeeRateRowsTableOrderingComposer,
          $$EmployeeRateRowsTableAnnotationComposer,
          $$EmployeeRateRowsTableCreateCompanionBuilder,
          $$EmployeeRateRowsTableUpdateCompanionBuilder,
          (EmployeeRateRow, $$EmployeeRateRowsTableReferences),
          EmployeeRateRow,
          PrefetchHooks Function({bool employee})
        > {
  $$EmployeeRateRowsTableTableManager(
    _$AppDatabase db,
    $EmployeeRateRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EmployeeRateRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EmployeeRateRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EmployeeRateRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> employee = const Value.absent(),
                Value<int> since = const Value.absent(),
                Value<String> terms = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EmployeeRateRowsCompanion(
                employee: employee,
                since: since,
                terms: terms,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int employee,
                required int since,
                required String terms,
                Value<int> rowid = const Value.absent(),
              }) => EmployeeRateRowsCompanion.insert(
                employee: employee,
                since: since,
                terms: terms,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$EmployeeRateRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({employee = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (employee) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.employee,
                                referencedTable:
                                    $$EmployeeRateRowsTableReferences
                                        ._employeeTable(db),
                                referencedColumn:
                                    $$EmployeeRateRowsTableReferences
                                        ._employeeTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$EmployeeRateRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EmployeeRateRowsTable,
      EmployeeRateRow,
      $$EmployeeRateRowsTableFilterComposer,
      $$EmployeeRateRowsTableOrderingComposer,
      $$EmployeeRateRowsTableAnnotationComposer,
      $$EmployeeRateRowsTableCreateCompanionBuilder,
      $$EmployeeRateRowsTableUpdateCompanionBuilder,
      (EmployeeRateRow, $$EmployeeRateRowsTableReferences),
      EmployeeRateRow,
      PrefetchHooks Function({bool employee})
    >;
typedef $$TeamShiftRowsTableCreateCompanionBuilder =
    TeamShiftRowsCompanion Function({
      Value<int> id,
      required int employee,
      required int start,
      Value<int?> finish,
      required int startOffset,
      Value<int?> endOffset,
      required String terms,
      required String category,
      required String note,
      required int overtime,
      required int breakMinutes,
      required bool live,
      Value<int> revision,
    });
typedef $$TeamShiftRowsTableUpdateCompanionBuilder =
    TeamShiftRowsCompanion Function({
      Value<int> id,
      Value<int> employee,
      Value<int> start,
      Value<int?> finish,
      Value<int> startOffset,
      Value<int?> endOffset,
      Value<String> terms,
      Value<String> category,
      Value<String> note,
      Value<int> overtime,
      Value<int> breakMinutes,
      Value<bool> live,
      Value<int> revision,
    });

final class $$TeamShiftRowsTableReferences
    extends BaseReferences<_$AppDatabase, $TeamShiftRowsTable, TeamShiftRow> {
  $$TeamShiftRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EmployeeRowsTable _employeeTable(_$AppDatabase db) =>
      db.employeeRows.createAlias(
        $_aliasNameGenerator(db.teamShiftRows.employee, db.employeeRows.id),
      );

  $$EmployeeRowsTableProcessedTableManager get employee {
    final $_column = $_itemColumn<int>('employee')!;

    final manager = $$EmployeeRowsTableTableManager(
      $_db,
      $_db.employeeRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_employeeTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TeamBreakRowsTable, List<TeamBreakRow>>
  _teamBreakRowsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.teamBreakRows,
    aliasName: $_aliasNameGenerator(
      db.teamShiftRows.id,
      db.teamBreakRows.shift,
    ),
  );

  $$TeamBreakRowsTableProcessedTableManager get teamBreakRowsRefs {
    final manager = $$TeamBreakRowsTableTableManager(
      $_db,
      $_db.teamBreakRows,
    ).filter((f) => f.shift.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_teamBreakRowsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TeamShiftRowsTableFilterComposer
    extends Composer<_$AppDatabase, $TeamShiftRowsTable> {
  $$TeamShiftRowsTableFilterComposer({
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

  ColumnFilters<int> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get finish => $composableBuilder(
    column: $table.finish,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startOffset => $composableBuilder(
    column: $table.startOffset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endOffset => $composableBuilder(
    column: $table.endOffset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get terms => $composableBuilder(
    column: $table.terms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get overtime => $composableBuilder(
    column: $table.overtime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get breakMinutes => $composableBuilder(
    column: $table.breakMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get live => $composableBuilder(
    column: $table.live,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get revision => $composableBuilder(
    column: $table.revision,
    builder: (column) => ColumnFilters(column),
  );

  $$EmployeeRowsTableFilterComposer get employee {
    final $$EmployeeRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employee,
      referencedTable: $db.employeeRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeeRowsTableFilterComposer(
            $db: $db,
            $table: $db.employeeRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> teamBreakRowsRefs(
    Expression<bool> Function($$TeamBreakRowsTableFilterComposer f) f,
  ) {
    final $$TeamBreakRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.teamBreakRows,
      getReferencedColumn: (t) => t.shift,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TeamBreakRowsTableFilterComposer(
            $db: $db,
            $table: $db.teamBreakRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TeamShiftRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $TeamShiftRowsTable> {
  $$TeamShiftRowsTableOrderingComposer({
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

  ColumnOrderings<int> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get finish => $composableBuilder(
    column: $table.finish,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startOffset => $composableBuilder(
    column: $table.startOffset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endOffset => $composableBuilder(
    column: $table.endOffset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get terms => $composableBuilder(
    column: $table.terms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get overtime => $composableBuilder(
    column: $table.overtime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get breakMinutes => $composableBuilder(
    column: $table.breakMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get live => $composableBuilder(
    column: $table.live,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get revision => $composableBuilder(
    column: $table.revision,
    builder: (column) => ColumnOrderings(column),
  );

  $$EmployeeRowsTableOrderingComposer get employee {
    final $$EmployeeRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employee,
      referencedTable: $db.employeeRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeeRowsTableOrderingComposer(
            $db: $db,
            $table: $db.employeeRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TeamShiftRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TeamShiftRowsTable> {
  $$TeamShiftRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get start =>
      $composableBuilder(column: $table.start, builder: (column) => column);

  GeneratedColumn<int> get finish =>
      $composableBuilder(column: $table.finish, builder: (column) => column);

  GeneratedColumn<int> get startOffset => $composableBuilder(
    column: $table.startOffset,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endOffset =>
      $composableBuilder(column: $table.endOffset, builder: (column) => column);

  GeneratedColumn<String> get terms =>
      $composableBuilder(column: $table.terms, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get overtime =>
      $composableBuilder(column: $table.overtime, builder: (column) => column);

  GeneratedColumn<int> get breakMinutes => $composableBuilder(
    column: $table.breakMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get live =>
      $composableBuilder(column: $table.live, builder: (column) => column);

  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  $$EmployeeRowsTableAnnotationComposer get employee {
    final $$EmployeeRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employee,
      referencedTable: $db.employeeRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeeRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.employeeRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> teamBreakRowsRefs<T extends Object>(
    Expression<T> Function($$TeamBreakRowsTableAnnotationComposer a) f,
  ) {
    final $$TeamBreakRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.teamBreakRows,
      getReferencedColumn: (t) => t.shift,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TeamBreakRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.teamBreakRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TeamShiftRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TeamShiftRowsTable,
          TeamShiftRow,
          $$TeamShiftRowsTableFilterComposer,
          $$TeamShiftRowsTableOrderingComposer,
          $$TeamShiftRowsTableAnnotationComposer,
          $$TeamShiftRowsTableCreateCompanionBuilder,
          $$TeamShiftRowsTableUpdateCompanionBuilder,
          (TeamShiftRow, $$TeamShiftRowsTableReferences),
          TeamShiftRow,
          PrefetchHooks Function({bool employee, bool teamBreakRowsRefs})
        > {
  $$TeamShiftRowsTableTableManager(_$AppDatabase db, $TeamShiftRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TeamShiftRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TeamShiftRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TeamShiftRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> employee = const Value.absent(),
                Value<int> start = const Value.absent(),
                Value<int?> finish = const Value.absent(),
                Value<int> startOffset = const Value.absent(),
                Value<int?> endOffset = const Value.absent(),
                Value<String> terms = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int> overtime = const Value.absent(),
                Value<int> breakMinutes = const Value.absent(),
                Value<bool> live = const Value.absent(),
                Value<int> revision = const Value.absent(),
              }) => TeamShiftRowsCompanion(
                id: id,
                employee: employee,
                start: start,
                finish: finish,
                startOffset: startOffset,
                endOffset: endOffset,
                terms: terms,
                category: category,
                note: note,
                overtime: overtime,
                breakMinutes: breakMinutes,
                live: live,
                revision: revision,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int employee,
                required int start,
                Value<int?> finish = const Value.absent(),
                required int startOffset,
                Value<int?> endOffset = const Value.absent(),
                required String terms,
                required String category,
                required String note,
                required int overtime,
                required int breakMinutes,
                required bool live,
                Value<int> revision = const Value.absent(),
              }) => TeamShiftRowsCompanion.insert(
                id: id,
                employee: employee,
                start: start,
                finish: finish,
                startOffset: startOffset,
                endOffset: endOffset,
                terms: terms,
                category: category,
                note: note,
                overtime: overtime,
                breakMinutes: breakMinutes,
                live: live,
                revision: revision,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TeamShiftRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({employee = false, teamBreakRowsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (teamBreakRowsRefs) db.teamBreakRows,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (employee) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.employee,
                                    referencedTable:
                                        $$TeamShiftRowsTableReferences
                                            ._employeeTable(db),
                                    referencedColumn:
                                        $$TeamShiftRowsTableReferences
                                            ._employeeTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (teamBreakRowsRefs)
                        await $_getPrefetchedData<
                          TeamShiftRow,
                          $TeamShiftRowsTable,
                          TeamBreakRow
                        >(
                          currentTable: table,
                          referencedTable: $$TeamShiftRowsTableReferences
                              ._teamBreakRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TeamShiftRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).teamBreakRowsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.shift == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TeamShiftRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TeamShiftRowsTable,
      TeamShiftRow,
      $$TeamShiftRowsTableFilterComposer,
      $$TeamShiftRowsTableOrderingComposer,
      $$TeamShiftRowsTableAnnotationComposer,
      $$TeamShiftRowsTableCreateCompanionBuilder,
      $$TeamShiftRowsTableUpdateCompanionBuilder,
      (TeamShiftRow, $$TeamShiftRowsTableReferences),
      TeamShiftRow,
      PrefetchHooks Function({bool employee, bool teamBreakRowsRefs})
    >;
typedef $$TeamBreakRowsTableCreateCompanionBuilder =
    TeamBreakRowsCompanion Function({
      required int shift,
      required int start,
      Value<int?> finish,
      Value<int> rowid,
    });
typedef $$TeamBreakRowsTableUpdateCompanionBuilder =
    TeamBreakRowsCompanion Function({
      Value<int> shift,
      Value<int> start,
      Value<int?> finish,
      Value<int> rowid,
    });

final class $$TeamBreakRowsTableReferences
    extends BaseReferences<_$AppDatabase, $TeamBreakRowsTable, TeamBreakRow> {
  $$TeamBreakRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TeamShiftRowsTable _shiftTable(_$AppDatabase db) =>
      db.teamShiftRows.createAlias(
        $_aliasNameGenerator(db.teamBreakRows.shift, db.teamShiftRows.id),
      );

  $$TeamShiftRowsTableProcessedTableManager get shift {
    final $_column = $_itemColumn<int>('shift')!;

    final manager = $$TeamShiftRowsTableTableManager(
      $_db,
      $_db.teamShiftRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_shiftTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TeamBreakRowsTableFilterComposer
    extends Composer<_$AppDatabase, $TeamBreakRowsTable> {
  $$TeamBreakRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get finish => $composableBuilder(
    column: $table.finish,
    builder: (column) => ColumnFilters(column),
  );

  $$TeamShiftRowsTableFilterComposer get shift {
    final $$TeamShiftRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shift,
      referencedTable: $db.teamShiftRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TeamShiftRowsTableFilterComposer(
            $db: $db,
            $table: $db.teamShiftRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TeamBreakRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $TeamBreakRowsTable> {
  $$TeamBreakRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get finish => $composableBuilder(
    column: $table.finish,
    builder: (column) => ColumnOrderings(column),
  );

  $$TeamShiftRowsTableOrderingComposer get shift {
    final $$TeamShiftRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shift,
      referencedTable: $db.teamShiftRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TeamShiftRowsTableOrderingComposer(
            $db: $db,
            $table: $db.teamShiftRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TeamBreakRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TeamBreakRowsTable> {
  $$TeamBreakRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get start =>
      $composableBuilder(column: $table.start, builder: (column) => column);

  GeneratedColumn<int> get finish =>
      $composableBuilder(column: $table.finish, builder: (column) => column);

  $$TeamShiftRowsTableAnnotationComposer get shift {
    final $$TeamShiftRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shift,
      referencedTable: $db.teamShiftRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TeamShiftRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.teamShiftRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TeamBreakRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TeamBreakRowsTable,
          TeamBreakRow,
          $$TeamBreakRowsTableFilterComposer,
          $$TeamBreakRowsTableOrderingComposer,
          $$TeamBreakRowsTableAnnotationComposer,
          $$TeamBreakRowsTableCreateCompanionBuilder,
          $$TeamBreakRowsTableUpdateCompanionBuilder,
          (TeamBreakRow, $$TeamBreakRowsTableReferences),
          TeamBreakRow,
          PrefetchHooks Function({bool shift})
        > {
  $$TeamBreakRowsTableTableManager(_$AppDatabase db, $TeamBreakRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TeamBreakRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TeamBreakRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TeamBreakRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> shift = const Value.absent(),
                Value<int> start = const Value.absent(),
                Value<int?> finish = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TeamBreakRowsCompanion(
                shift: shift,
                start: start,
                finish: finish,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int shift,
                required int start,
                Value<int?> finish = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TeamBreakRowsCompanion.insert(
                shift: shift,
                start: start,
                finish: finish,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TeamBreakRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({shift = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (shift) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.shift,
                                referencedTable: $$TeamBreakRowsTableReferences
                                    ._shiftTable(db),
                                referencedColumn: $$TeamBreakRowsTableReferences
                                    ._shiftTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TeamBreakRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TeamBreakRowsTable,
      TeamBreakRow,
      $$TeamBreakRowsTableFilterComposer,
      $$TeamBreakRowsTableOrderingComposer,
      $$TeamBreakRowsTableAnnotationComposer,
      $$TeamBreakRowsTableCreateCompanionBuilder,
      $$TeamBreakRowsTableUpdateCompanionBuilder,
      (TeamBreakRow, $$TeamBreakRowsTableReferences),
      TeamBreakRow,
      PrefetchHooks Function({bool shift})
    >;
typedef $$ShiftChangeRowsTableCreateCompanionBuilder =
    ShiftChangeRowsCompanion Function({
      Value<int> id,
      required int shift,
      required int changed,
      required String previous,
    });
typedef $$ShiftChangeRowsTableUpdateCompanionBuilder =
    ShiftChangeRowsCompanion Function({
      Value<int> id,
      Value<int> shift,
      Value<int> changed,
      Value<String> previous,
    });

class $$ShiftChangeRowsTableFilterComposer
    extends Composer<_$AppDatabase, $ShiftChangeRowsTable> {
  $$ShiftChangeRowsTableFilterComposer({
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

  ColumnFilters<int> get shift => $composableBuilder(
    column: $table.shift,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changed => $composableBuilder(
    column: $table.changed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get previous => $composableBuilder(
    column: $table.previous,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ShiftChangeRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $ShiftChangeRowsTable> {
  $$ShiftChangeRowsTableOrderingComposer({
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

  ColumnOrderings<int> get shift => $composableBuilder(
    column: $table.shift,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changed => $composableBuilder(
    column: $table.changed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get previous => $composableBuilder(
    column: $table.previous,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ShiftChangeRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShiftChangeRowsTable> {
  $$ShiftChangeRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get shift =>
      $composableBuilder(column: $table.shift, builder: (column) => column);

  GeneratedColumn<int> get changed =>
      $composableBuilder(column: $table.changed, builder: (column) => column);

  GeneratedColumn<String> get previous =>
      $composableBuilder(column: $table.previous, builder: (column) => column);
}

class $$ShiftChangeRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShiftChangeRowsTable,
          ShiftChangeRow,
          $$ShiftChangeRowsTableFilterComposer,
          $$ShiftChangeRowsTableOrderingComposer,
          $$ShiftChangeRowsTableAnnotationComposer,
          $$ShiftChangeRowsTableCreateCompanionBuilder,
          $$ShiftChangeRowsTableUpdateCompanionBuilder,
          (
            ShiftChangeRow,
            BaseReferences<
              _$AppDatabase,
              $ShiftChangeRowsTable,
              ShiftChangeRow
            >,
          ),
          ShiftChangeRow,
          PrefetchHooks Function()
        > {
  $$ShiftChangeRowsTableTableManager(
    _$AppDatabase db,
    $ShiftChangeRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShiftChangeRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShiftChangeRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShiftChangeRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> shift = const Value.absent(),
                Value<int> changed = const Value.absent(),
                Value<String> previous = const Value.absent(),
              }) => ShiftChangeRowsCompanion(
                id: id,
                shift: shift,
                changed: changed,
                previous: previous,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int shift,
                required int changed,
                required String previous,
              }) => ShiftChangeRowsCompanion.insert(
                id: id,
                shift: shift,
                changed: changed,
                previous: previous,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ShiftChangeRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShiftChangeRowsTable,
      ShiftChangeRow,
      $$ShiftChangeRowsTableFilterComposer,
      $$ShiftChangeRowsTableOrderingComposer,
      $$ShiftChangeRowsTableAnnotationComposer,
      $$ShiftChangeRowsTableCreateCompanionBuilder,
      $$ShiftChangeRowsTableUpdateCompanionBuilder,
      (
        ShiftChangeRow,
        BaseReferences<_$AppDatabase, $ShiftChangeRowsTable, ShiftChangeRow>,
      ),
      ShiftChangeRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ShiftRowsTableTableManager get shiftRows =>
      $$ShiftRowsTableTableManager(_db, _db.shiftRows);
  $$ActivePunchRowsTableTableManager get activePunchRows =>
      $$ActivePunchRowsTableTableManager(_db, _db.activePunchRows);
  $$SettingsRowsTableTableManager get settingsRows =>
      $$SettingsRowsTableTableManager(_db, _db.settingsRows);
  $$BusinessRowsTableTableManager get businessRows =>
      $$BusinessRowsTableTableManager(_db, _db.businessRows);
  $$EmployeeRowsTableTableManager get employeeRows =>
      $$EmployeeRowsTableTableManager(_db, _db.employeeRows);
  $$EmployeeRateRowsTableTableManager get employeeRateRows =>
      $$EmployeeRateRowsTableTableManager(_db, _db.employeeRateRows);
  $$TeamShiftRowsTableTableManager get teamShiftRows =>
      $$TeamShiftRowsTableTableManager(_db, _db.teamShiftRows);
  $$TeamBreakRowsTableTableManager get teamBreakRows =>
      $$TeamBreakRowsTableTableManager(_db, _db.teamBreakRows);
  $$ShiftChangeRowsTableTableManager get shiftChangeRows =>
      $$ShiftChangeRowsTableTableManager(_db, _db.shiftChangeRows);
}
