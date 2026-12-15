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
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _startAtMeta =
      const VerificationMeta('startAt');
  @override
  late final GeneratedColumn<DateTime> startAt = GeneratedColumn<DateTime>(
      'start_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _endAtMeta = const VerificationMeta('endAt');
  @override
  late final GeneratedColumn<DateTime> endAt = GeneratedColumn<DateTime>(
      'end_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payJsonMeta =
      const VerificationMeta('payJson');
  @override
  late final GeneratedColumn<String> payJson = GeneratedColumn<String>(
      'pay_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('{}'));
  static const VerificationMeta _companyMeta =
      const VerificationMeta('company');
  @override
  late final GeneratedColumn<String> company = GeneratedColumn<String>(
      'company', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _overtimeMinutesMeta =
      const VerificationMeta('overtimeMinutes');
  @override
  late final GeneratedColumn<int> overtimeMinutes = GeneratedColumn<int>(
      'overtime_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
      'source', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        startAt,
        endAt,
        category,
        payJson,
        company,
        note,
        overtimeMinutes,
        source,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shift_rows';
  @override
  VerificationContext validateIntegrity(Insertable<ShiftRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('start_at')) {
      context.handle(_startAtMeta,
          startAt.isAcceptableOrUnknown(data['start_at']!, _startAtMeta));
    } else if (isInserting) {
      context.missing(_startAtMeta);
    }
    if (data.containsKey('end_at')) {
      context.handle(
          _endAtMeta, endAt.isAcceptableOrUnknown(data['end_at']!, _endAtMeta));
    } else if (isInserting) {
      context.missing(_endAtMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('pay_json')) {
      context.handle(_payJsonMeta,
          payJson.isAcceptableOrUnknown(data['pay_json']!, _payJsonMeta));
    }
    if (data.containsKey('company')) {
      context.handle(_companyMeta,
          company.isAcceptableOrUnknown(data['company']!, _companyMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('overtime_minutes')) {
      context.handle(
          _overtimeMinutesMeta,
          overtimeMinutes.isAcceptableOrUnknown(
              data['overtime_minutes']!, _overtimeMinutesMeta));
    }
    if (data.containsKey('source')) {
      context.handle(_sourceMeta,
          source.isAcceptableOrUnknown(data['source']!, _sourceMeta));
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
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
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      startAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_at'])!,
      endAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_at'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      payJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pay_json'])!,
      company: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}company'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note'])!,
      overtimeMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}overtime_minutes'])!,
      source: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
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
  final String payJson;
  final String company;
  final String note;
  final int overtimeMinutes;
  final String source;
  final DateTime createdAt;
  const ShiftRow(
      {required this.id,
      required this.startAt,
      required this.endAt,
      required this.category,
      required this.payJson,
      required this.company,
      required this.note,
      required this.overtimeMinutes,
      required this.source,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['start_at'] = Variable<DateTime>(startAt);
    map['end_at'] = Variable<DateTime>(endAt);
    map['category'] = Variable<String>(category);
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
      payJson: Value(payJson),
      company: Value(company),
      note: Value(note),
      overtimeMinutes: Value(overtimeMinutes),
      source: Value(source),
      createdAt: Value(createdAt),
    );
  }

  factory ShiftRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShiftRow(
      id: serializer.fromJson<String>(json['id']),
      startAt: serializer.fromJson<DateTime>(json['startAt']),
      endAt: serializer.fromJson<DateTime>(json['endAt']),
      category: serializer.fromJson<String>(json['category']),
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
      'payJson': serializer.toJson<String>(payJson),
      'company': serializer.toJson<String>(company),
      'note': serializer.toJson<String>(note),
      'overtimeMinutes': serializer.toJson<int>(overtimeMinutes),
      'source': serializer.toJson<String>(source),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ShiftRow copyWith(
          {String? id,
          DateTime? startAt,
          DateTime? endAt,
          String? category,
          String? payJson,
          String? company,
          String? note,
          int? overtimeMinutes,
          String? source,
          DateTime? createdAt}) =>
      ShiftRow(
        id: id ?? this.id,
        startAt: startAt ?? this.startAt,
        endAt: endAt ?? this.endAt,
        category: category ?? this.category,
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
  int get hashCode => Object.hash(id, startAt, endAt, category, payJson,
      company, note, overtimeMinutes, source, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShiftRow &&
          other.id == this.id &&
          other.startAt == this.startAt &&
          other.endAt == this.endAt &&
          other.category == this.category &&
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
    this.payJson = const Value.absent(),
    this.company = const Value.absent(),
    this.note = const Value.absent(),
    this.overtimeMinutes = const Value.absent(),
    required String source,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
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
      if (payJson != null) 'pay_json': payJson,
      if (company != null) 'company': company,
      if (note != null) 'note': note,
      if (overtimeMinutes != null) 'overtime_minutes': overtimeMinutes,
      if (source != null) 'source': source,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShiftRowsCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? startAt,
      Value<DateTime>? endAt,
      Value<String>? category,
      Value<String>? payJson,
      Value<String>? company,
      Value<String>? note,
      Value<int>? overtimeMinutes,
      Value<String>? source,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return ShiftRowsCompanion(
      id: id ?? this.id,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      category: category ?? this.category,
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
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _startedAtMeta =
      const VerificationMeta('startedAt');
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
      'started_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payJsonMeta =
      const VerificationMeta('payJson');
  @override
  late final GeneratedColumn<String> payJson = GeneratedColumn<String>(
      'pay_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('{}'));
  static const VerificationMeta _companyMeta =
      const VerificationMeta('company');
  @override
  late final GeneratedColumn<String> company = GeneratedColumn<String>(
      'company', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  @override
  List<GeneratedColumn> get $columns =>
      [id, startedAt, category, payJson, company, note];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'active_punch_rows';
  @override
  VerificationContext validateIntegrity(Insertable<ActivePunchRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(_startedAtMeta,
          startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta));
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('pay_json')) {
      context.handle(_payJsonMeta,
          payJson.isAcceptableOrUnknown(data['pay_json']!, _payJsonMeta));
    }
    if (data.containsKey('company')) {
      context.handle(_companyMeta,
          company.isAcceptableOrUnknown(data['company']!, _companyMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActivePunchRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActivePunchRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      startedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}started_at'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      payJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pay_json'])!,
      company: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}company'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note'])!,
    );
  }

  @override
  $ActivePunchRowsTable createAlias(String alias) {
    return $ActivePunchRowsTable(attachedDatabase, alias);
  }
}

class ActivePunchRow extends DataClass implements Insertable<ActivePunchRow> {
  final int id;
  final DateTime startedAt;
  final String category;
  final String payJson;
  final String company;
  final String note;
  const ActivePunchRow(
      {required this.id,
      required this.startedAt,
      required this.category,
      required this.payJson,
      required this.company,
      required this.note});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['category'] = Variable<String>(category);
    map['pay_json'] = Variable<String>(payJson);
    map['company'] = Variable<String>(company);
    map['note'] = Variable<String>(note);
    return map;
  }

  ActivePunchRowsCompanion toCompanion(bool nullToAbsent) {
    return ActivePunchRowsCompanion(
      id: Value(id),
      startedAt: Value(startedAt),
      category: Value(category),
      payJson: Value(payJson),
      company: Value(company),
      note: Value(note),
    );
  }

  factory ActivePunchRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActivePunchRow(
      id: serializer.fromJson<int>(json['id']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      category: serializer.fromJson<String>(json['category']),
      payJson: serializer.fromJson<String>(json['payJson']),
      company: serializer.fromJson<String>(json['company']),
      note: serializer.fromJson<String>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'category': serializer.toJson<String>(category),
      'payJson': serializer.toJson<String>(payJson),
      'company': serializer.toJson<String>(company),
      'note': serializer.toJson<String>(note),
    };
  }

  ActivePunchRow copyWith(
          {int? id,
          DateTime? startedAt,
          String? category,
          String? payJson,
          String? company,
          String? note}) =>
      ActivePunchRow(
        id: id ?? this.id,
        startedAt: startedAt ?? this.startedAt,
        category: category ?? this.category,
        payJson: payJson ?? this.payJson,
        company: company ?? this.company,
        note: note ?? this.note,
      );
  ActivePunchRow copyWithCompanion(ActivePunchRowsCompanion data) {
    return ActivePunchRow(
      id: data.id.present ? data.id.value : this.id,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      category: data.category.present ? data.category.value : this.category,
      payJson: data.payJson.present ? data.payJson.value : this.payJson,
      company: data.company.present ? data.company.value : this.company,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActivePunchRow(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('category: $category, ')
          ..write('payJson: $payJson, ')
          ..write('company: $company, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, startedAt, category, payJson, company, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActivePunchRow &&
          other.id == this.id &&
          other.startedAt == this.startedAt &&
          other.category == this.category &&
          other.payJson == this.payJson &&
          other.company == this.company &&
          other.note == this.note);
}

class ActivePunchRowsCompanion extends UpdateCompanion<ActivePunchRow> {
  final Value<int> id;
  final Value<DateTime> startedAt;
  final Value<String> category;
  final Value<String> payJson;
  final Value<String> company;
  final Value<String> note;
  const ActivePunchRowsCompanion({
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.category = const Value.absent(),
    this.payJson = const Value.absent(),
    this.company = const Value.absent(),
    this.note = const Value.absent(),
  });
  ActivePunchRowsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime startedAt,
    required String category,
    this.payJson = const Value.absent(),
    this.company = const Value.absent(),
    this.note = const Value.absent(),
  })  : startedAt = Value(startedAt),
        category = Value(category);
  static Insertable<ActivePunchRow> custom({
    Expression<int>? id,
    Expression<DateTime>? startedAt,
    Expression<String>? category,
    Expression<String>? payJson,
    Expression<String>? company,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAt != null) 'started_at': startedAt,
      if (category != null) 'category': category,
      if (payJson != null) 'pay_json': payJson,
      if (company != null) 'company': company,
      if (note != null) 'note': note,
    });
  }

  ActivePunchRowsCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? startedAt,
      Value<String>? category,
      Value<String>? payJson,
      Value<String>? company,
      Value<String>? note}) {
    return ActivePunchRowsCompanion(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      category: category ?? this.category,
      payJson: payJson ?? this.payJson,
      company: company ?? this.company,
      note: note ?? this.note,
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
    if (category.present) {
      map['category'] = Variable<String>(category.value);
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
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('category: $category, ')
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
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _hourlyRateEurMeta =
      const VerificationMeta('hourlyRateEur');
  @override
  late final GeneratedColumn<double> hourlyRateEur = GeneratedColumn<double>(
      'hourly_rate_eur', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(15.0));
  static const VerificationMeta _roundingModeMeta =
      const VerificationMeta('roundingMode');
  @override
  late final GeneratedColumn<String> roundingMode = GeneratedColumn<String>(
      'rounding_mode', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('threshold'));
  static const VerificationMeta _roundingIntervalMinutesMeta =
      const VerificationMeta('roundingIntervalMinutes');
  @override
  late final GeneratedColumn<int> roundingIntervalMinutes =
      GeneratedColumn<int>('rounding_interval_minutes', aliasedName, false,
          type: DriftSqlType.int,
          requiredDuringInsert: false,
          defaultValue: const Constant(30));
  static const VerificationMeta _roundingThresholdMinutesMeta =
      const VerificationMeta('roundingThresholdMinutes');
  @override
  late final GeneratedColumn<int> roundingThresholdMinutes =
      GeneratedColumn<int>('rounding_threshold_minutes', aliasedName, false,
          type: DriftSqlType.int,
          requiredDuringInsert: false,
          defaultValue: const Constant(15));
  static const VerificationMeta _languageCodeMeta =
      const VerificationMeta('languageCode');
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
      'language_code', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('de'));
  static const VerificationMeta _agbAcceptedMeta =
      const VerificationMeta('agbAccepted');
  @override
  late final GeneratedColumn<bool> agbAccepted = GeneratedColumn<bool>(
      'agb_accepted', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("agb_accepted" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _privacyAcceptedMeta =
      const VerificationMeta('privacyAccepted');
  @override
  late final GeneratedColumn<bool> privacyAccepted = GeneratedColumn<bool>(
      'privacy_accepted', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("privacy_accepted" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _permissionsAcceptedMeta =
      const VerificationMeta('permissionsAccepted');
  @override
  late final GeneratedColumn<bool> permissionsAccepted = GeneratedColumn<bool>(
      'permissions_accepted', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("permissions_accepted" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _microphoneEnabledMeta =
      const VerificationMeta('microphoneEnabled');
  @override
  late final GeneratedColumn<bool> microphoneEnabled = GeneratedColumn<bool>(
      'microphone_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("microphone_enabled" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _consentAcceptedAtMeta =
      const VerificationMeta('consentAcceptedAt');
  @override
  late final GeneratedColumn<DateTime> consentAcceptedAt =
      GeneratedColumn<DateTime>('consent_accepted_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _profileJsonMeta =
      const VerificationMeta('profileJson');
  @override
  late final GeneratedColumn<String> profileJson = GeneratedColumn<String>(
      'profile_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('{}'));
  static const VerificationMeta _tourCompletedMeta =
      const VerificationMeta('tourCompleted');
  @override
  late final GeneratedColumn<bool> tourCompleted = GeneratedColumn<bool>(
      'tour_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("tour_completed" IN (0, 1))'),
      defaultValue: const Constant(false));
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
        tourCompleted
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings_rows';
  @override
  VerificationContext validateIntegrity(Insertable<SettingsRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('hourly_rate_eur')) {
      context.handle(
          _hourlyRateEurMeta,
          hourlyRateEur.isAcceptableOrUnknown(
              data['hourly_rate_eur']!, _hourlyRateEurMeta));
    }
    if (data.containsKey('rounding_mode')) {
      context.handle(
          _roundingModeMeta,
          roundingMode.isAcceptableOrUnknown(
              data['rounding_mode']!, _roundingModeMeta));
    }
    if (data.containsKey('rounding_interval_minutes')) {
      context.handle(
          _roundingIntervalMinutesMeta,
          roundingIntervalMinutes.isAcceptableOrUnknown(
              data['rounding_interval_minutes']!,
              _roundingIntervalMinutesMeta));
    }
    if (data.containsKey('rounding_threshold_minutes')) {
      context.handle(
          _roundingThresholdMinutesMeta,
          roundingThresholdMinutes.isAcceptableOrUnknown(
              data['rounding_threshold_minutes']!,
              _roundingThresholdMinutesMeta));
    }
    if (data.containsKey('language_code')) {
      context.handle(
          _languageCodeMeta,
          languageCode.isAcceptableOrUnknown(
              data['language_code']!, _languageCodeMeta));
    }
    if (data.containsKey('agb_accepted')) {
      context.handle(
          _agbAcceptedMeta,
          agbAccepted.isAcceptableOrUnknown(
              data['agb_accepted']!, _agbAcceptedMeta));
    }
    if (data.containsKey('privacy_accepted')) {
      context.handle(
          _privacyAcceptedMeta,
          privacyAccepted.isAcceptableOrUnknown(
              data['privacy_accepted']!, _privacyAcceptedMeta));
    }
    if (data.containsKey('permissions_accepted')) {
      context.handle(
          _permissionsAcceptedMeta,
          permissionsAccepted.isAcceptableOrUnknown(
              data['permissions_accepted']!, _permissionsAcceptedMeta));
    }
    if (data.containsKey('microphone_enabled')) {
      context.handle(
          _microphoneEnabledMeta,
          microphoneEnabled.isAcceptableOrUnknown(
              data['microphone_enabled']!, _microphoneEnabledMeta));
    }
    if (data.containsKey('consent_accepted_at')) {
      context.handle(
          _consentAcceptedAtMeta,
          consentAcceptedAt.isAcceptableOrUnknown(
              data['consent_accepted_at']!, _consentAcceptedAtMeta));
    }
    if (data.containsKey('profile_json')) {
      context.handle(
          _profileJsonMeta,
          profileJson.isAcceptableOrUnknown(
              data['profile_json']!, _profileJsonMeta));
    }
    if (data.containsKey('tour_completed')) {
      context.handle(
          _tourCompletedMeta,
          tourCompleted.isAcceptableOrUnknown(
              data['tour_completed']!, _tourCompletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingsRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      hourlyRateEur: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}hourly_rate_eur'])!,
      roundingMode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}rounding_mode'])!,
      roundingIntervalMinutes: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}rounding_interval_minutes'])!,
      roundingThresholdMinutes: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}rounding_threshold_minutes'])!,
      languageCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}language_code'])!,
      agbAccepted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}agb_accepted'])!,
      privacyAccepted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}privacy_accepted'])!,
      permissionsAccepted: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}permissions_accepted'])!,
      microphoneEnabled: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}microphone_enabled'])!,
      consentAcceptedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}consent_accepted_at']),
      profileJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_json'])!,
      tourCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}tour_completed'])!,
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
  const SettingsRow(
      {required this.id,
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
      required this.tourCompleted});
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

  factory SettingsRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingsRow(
      id: serializer.fromJson<int>(json['id']),
      hourlyRateEur: serializer.fromJson<double>(json['hourlyRateEur']),
      roundingMode: serializer.fromJson<String>(json['roundingMode']),
      roundingIntervalMinutes:
          serializer.fromJson<int>(json['roundingIntervalMinutes']),
      roundingThresholdMinutes:
          serializer.fromJson<int>(json['roundingThresholdMinutes']),
      languageCode: serializer.fromJson<String>(json['languageCode']),
      agbAccepted: serializer.fromJson<bool>(json['agbAccepted']),
      privacyAccepted: serializer.fromJson<bool>(json['privacyAccepted']),
      permissionsAccepted:
          serializer.fromJson<bool>(json['permissionsAccepted']),
      microphoneEnabled: serializer.fromJson<bool>(json['microphoneEnabled']),
      consentAcceptedAt:
          serializer.fromJson<DateTime?>(json['consentAcceptedAt']),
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
      'roundingIntervalMinutes':
          serializer.toJson<int>(roundingIntervalMinutes),
      'roundingThresholdMinutes':
          serializer.toJson<int>(roundingThresholdMinutes),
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

  SettingsRow copyWith(
          {int? id,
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
          bool? tourCompleted}) =>
      SettingsRow(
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
      agbAccepted:
          data.agbAccepted.present ? data.agbAccepted.value : this.agbAccepted,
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
      profileJson:
          data.profileJson.present ? data.profileJson.value : this.profileJson,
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
      tourCompleted);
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

  SettingsRowsCompanion copyWith(
      {Value<int>? id,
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
      Value<bool>? tourCompleted}) {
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
      map['rounding_interval_minutes'] =
          Variable<int>(roundingIntervalMinutes.value);
    }
    if (roundingThresholdMinutes.present) {
      map['rounding_threshold_minutes'] =
          Variable<int>(roundingThresholdMinutes.value);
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

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ShiftRowsTable shiftRows = $ShiftRowsTable(this);
  late final $ActivePunchRowsTable activePunchRows =
      $ActivePunchRowsTable(this);
  late final $SettingsRowsTable settingsRows = $SettingsRowsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [shiftRows, activePunchRows, settingsRows];
}

typedef $$ShiftRowsTableCreateCompanionBuilder = ShiftRowsCompanion Function({
  required String id,
  required DateTime startAt,
  required DateTime endAt,
  required String category,
  Value<String> payJson,
  Value<String> company,
  Value<String> note,
  Value<int> overtimeMinutes,
  required String source,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$ShiftRowsTableUpdateCompanionBuilder = ShiftRowsCompanion Function({
  Value<String> id,
  Value<DateTime> startAt,
  Value<DateTime> endAt,
  Value<String> category,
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
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startAt => $composableBuilder(
      column: $table.startAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endAt => $composableBuilder(
      column: $table.endAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payJson => $composableBuilder(
      column: $table.payJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get company => $composableBuilder(
      column: $table.company, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get overtimeMinutes => $composableBuilder(
      column: $table.overtimeMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get source => $composableBuilder(
      column: $table.source, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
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
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startAt => $composableBuilder(
      column: $table.startAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endAt => $composableBuilder(
      column: $table.endAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payJson => $composableBuilder(
      column: $table.payJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get company => $composableBuilder(
      column: $table.company, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get overtimeMinutes => $composableBuilder(
      column: $table.overtimeMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get source => $composableBuilder(
      column: $table.source, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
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

  GeneratedColumn<String> get payJson =>
      $composableBuilder(column: $table.payJson, builder: (column) => column);

  GeneratedColumn<String> get company =>
      $composableBuilder(column: $table.company, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get overtimeMinutes => $composableBuilder(
      column: $table.overtimeMinutes, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ShiftRowsTableTableManager extends RootTableManager<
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
    PrefetchHooks Function()> {
  $$ShiftRowsTableTableManager(_$AppDatabase db, $ShiftRowsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShiftRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShiftRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShiftRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> startAt = const Value.absent(),
            Value<DateTime> endAt = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> payJson = const Value.absent(),
            Value<String> company = const Value.absent(),
            Value<String> note = const Value.absent(),
            Value<int> overtimeMinutes = const Value.absent(),
            Value<String> source = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ShiftRowsCompanion(
            id: id,
            startAt: startAt,
            endAt: endAt,
            category: category,
            payJson: payJson,
            company: company,
            note: note,
            overtimeMinutes: overtimeMinutes,
            source: source,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime startAt,
            required DateTime endAt,
            required String category,
            Value<String> payJson = const Value.absent(),
            Value<String> company = const Value.absent(),
            Value<String> note = const Value.absent(),
            Value<int> overtimeMinutes = const Value.absent(),
            required String source,
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              ShiftRowsCompanion.insert(
            id: id,
            startAt: startAt,
            endAt: endAt,
            category: category,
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
        ));
}

typedef $$ShiftRowsTableProcessedTableManager = ProcessedTableManager<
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
    PrefetchHooks Function()>;
typedef $$ActivePunchRowsTableCreateCompanionBuilder = ActivePunchRowsCompanion
    Function({
  Value<int> id,
  required DateTime startedAt,
  required String category,
  Value<String> payJson,
  Value<String> company,
  Value<String> note,
});
typedef $$ActivePunchRowsTableUpdateCompanionBuilder = ActivePunchRowsCompanion
    Function({
  Value<int> id,
  Value<DateTime> startedAt,
  Value<String> category,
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
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payJson => $composableBuilder(
      column: $table.payJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get company => $composableBuilder(
      column: $table.company, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));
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
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payJson => $composableBuilder(
      column: $table.payJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get company => $composableBuilder(
      column: $table.company, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));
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
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get payJson =>
      $composableBuilder(column: $table.payJson, builder: (column) => column);

  GeneratedColumn<String> get company =>
      $composableBuilder(column: $table.company, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$ActivePunchRowsTableTableManager extends RootTableManager<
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
      BaseReferences<_$AppDatabase, $ActivePunchRowsTable, ActivePunchRow>
    ),
    ActivePunchRow,
    PrefetchHooks Function()> {
  $$ActivePunchRowsTableTableManager(
      _$AppDatabase db, $ActivePunchRowsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActivePunchRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActivePunchRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActivePunchRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> startedAt = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> payJson = const Value.absent(),
            Value<String> company = const Value.absent(),
            Value<String> note = const Value.absent(),
          }) =>
              ActivePunchRowsCompanion(
            id: id,
            startedAt: startedAt,
            category: category,
            payJson: payJson,
            company: company,
            note: note,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime startedAt,
            required String category,
            Value<String> payJson = const Value.absent(),
            Value<String> company = const Value.absent(),
            Value<String> note = const Value.absent(),
          }) =>
              ActivePunchRowsCompanion.insert(
            id: id,
            startedAt: startedAt,
            category: category,
            payJson: payJson,
            company: company,
            note: note,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ActivePunchRowsTableProcessedTableManager = ProcessedTableManager<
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
      BaseReferences<_$AppDatabase, $ActivePunchRowsTable, ActivePunchRow>
    ),
    ActivePunchRow,
    PrefetchHooks Function()>;
typedef $$SettingsRowsTableCreateCompanionBuilder = SettingsRowsCompanion
    Function({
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
typedef $$SettingsRowsTableUpdateCompanionBuilder = SettingsRowsCompanion
    Function({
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
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get hourlyRateEur => $composableBuilder(
      column: $table.hourlyRateEur, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get roundingMode => $composableBuilder(
      column: $table.roundingMode, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get roundingIntervalMinutes => $composableBuilder(
      column: $table.roundingIntervalMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get roundingThresholdMinutes => $composableBuilder(
      column: $table.roundingThresholdMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get languageCode => $composableBuilder(
      column: $table.languageCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get agbAccepted => $composableBuilder(
      column: $table.agbAccepted, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get privacyAccepted => $composableBuilder(
      column: $table.privacyAccepted,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get permissionsAccepted => $composableBuilder(
      column: $table.permissionsAccepted,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get microphoneEnabled => $composableBuilder(
      column: $table.microphoneEnabled,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get consentAcceptedAt => $composableBuilder(
      column: $table.consentAcceptedAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get profileJson => $composableBuilder(
      column: $table.profileJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get tourCompleted => $composableBuilder(
      column: $table.tourCompleted, builder: (column) => ColumnFilters(column));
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
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get hourlyRateEur => $composableBuilder(
      column: $table.hourlyRateEur,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get roundingMode => $composableBuilder(
      column: $table.roundingMode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get roundingIntervalMinutes => $composableBuilder(
      column: $table.roundingIntervalMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get roundingThresholdMinutes => $composableBuilder(
      column: $table.roundingThresholdMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get languageCode => $composableBuilder(
      column: $table.languageCode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get agbAccepted => $composableBuilder(
      column: $table.agbAccepted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get privacyAccepted => $composableBuilder(
      column: $table.privacyAccepted,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get permissionsAccepted => $composableBuilder(
      column: $table.permissionsAccepted,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get microphoneEnabled => $composableBuilder(
      column: $table.microphoneEnabled,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get consentAcceptedAt => $composableBuilder(
      column: $table.consentAcceptedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get profileJson => $composableBuilder(
      column: $table.profileJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get tourCompleted => $composableBuilder(
      column: $table.tourCompleted,
      builder: (column) => ColumnOrderings(column));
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
      column: $table.hourlyRateEur, builder: (column) => column);

  GeneratedColumn<String> get roundingMode => $composableBuilder(
      column: $table.roundingMode, builder: (column) => column);

  GeneratedColumn<int> get roundingIntervalMinutes => $composableBuilder(
      column: $table.roundingIntervalMinutes, builder: (column) => column);

  GeneratedColumn<int> get roundingThresholdMinutes => $composableBuilder(
      column: $table.roundingThresholdMinutes, builder: (column) => column);

  GeneratedColumn<String> get languageCode => $composableBuilder(
      column: $table.languageCode, builder: (column) => column);

  GeneratedColumn<bool> get agbAccepted => $composableBuilder(
      column: $table.agbAccepted, builder: (column) => column);

  GeneratedColumn<bool> get privacyAccepted => $composableBuilder(
      column: $table.privacyAccepted, builder: (column) => column);

  GeneratedColumn<bool> get permissionsAccepted => $composableBuilder(
      column: $table.permissionsAccepted, builder: (column) => column);

  GeneratedColumn<bool> get microphoneEnabled => $composableBuilder(
      column: $table.microphoneEnabled, builder: (column) => column);

  GeneratedColumn<DateTime> get consentAcceptedAt => $composableBuilder(
      column: $table.consentAcceptedAt, builder: (column) => column);

  GeneratedColumn<String> get profileJson => $composableBuilder(
      column: $table.profileJson, builder: (column) => column);

  GeneratedColumn<bool> get tourCompleted => $composableBuilder(
      column: $table.tourCompleted, builder: (column) => column);
}

class $$SettingsRowsTableTableManager extends RootTableManager<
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
      BaseReferences<_$AppDatabase, $SettingsRowsTable, SettingsRow>
    ),
    SettingsRow,
    PrefetchHooks Function()> {
  $$SettingsRowsTableTableManager(_$AppDatabase db, $SettingsRowsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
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
          }) =>
              SettingsRowsCompanion(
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
          createCompanionCallback: ({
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
          }) =>
              SettingsRowsCompanion.insert(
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
        ));
}

typedef $$SettingsRowsTableProcessedTableManager = ProcessedTableManager<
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
      BaseReferences<_$AppDatabase, $SettingsRowsTable, SettingsRow>
    ),
    SettingsRow,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ShiftRowsTableTableManager get shiftRows =>
      $$ShiftRowsTableTableManager(_db, _db.shiftRows);
  $$ActivePunchRowsTableTableManager get activePunchRows =>
      $$ActivePunchRowsTableTableManager(_db, _db.activePunchRows);
  $$SettingsRowsTableTableManager get settingsRows =>
      $$SettingsRowsTableTableManager(_db, _db.settingsRows);
}
