import 'package:drift/drift.dart';

/// Genau ein lokaler Betrieb. Ohne Zeile gilt der Privatmodus, auch direkt
/// nach einem Update. Die Konfiguration enthält keine privaten Profildaten.
class BusinessRows extends Table {
  IntColumn get id => integer()();
  BoolColumn get enabled => boolean()();
  TextColumn get config => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class EmployeeRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get number => text().nullable().unique()();
  TextColumn get details => text()();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();
}

class EmployeeRateRows extends Table {
  IntColumn get employee => integer().customConstraint('NOT NULL REFERENCES employee_rows(id)')();
  IntColumn get since => integer()();
  TextColumn get terms => text()();
  @override
  Set<Column> get primaryKey => {employee, since};
}

/// Zeitpunkte sind Epoch-Millisekunden. Die beiden UTC-Abstände halten
/// den angezeigten Arbeitstag auch nach Reisen und Zeitumstellungen stabil.
class TeamShiftRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get employee => integer().customConstraint('NOT NULL REFERENCES employee_rows(id)')();
  IntColumn get start => integer()();
  IntColumn get finish => integer().nullable()();
  IntColumn get startOffset => integer()();
  IntColumn get endOffset => integer().nullable()();
  TextColumn get terms => text()();
  TextColumn get category => text()();
  TextColumn get note => text()();
  IntColumn get overtime => integer()();
  IntColumn get breakMinutes => integer()();
  BoolColumn get live => boolean()();
  IntColumn get revision => integer().withDefault(const Constant(0))();
}

class TeamBreakRows extends Table {
  IntColumn get shift => integer().customConstraint('NOT NULL REFERENCES team_shift_rows(id)')();
  IntColumn get start => integer()();
  IntColumn get finish => integer().nullable()();
  @override
  Set<Column> get primaryKey => {shift, start};
}

class ShiftChangeRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get shift => integer()();
  IntColumn get changed => integer()();
  TextColumn get previous => text()();
}
