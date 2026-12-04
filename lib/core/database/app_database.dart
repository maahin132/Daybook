
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

// 1. Parties: Customers and Contractors
class Parties extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text().withLength(min: 1, max: 100)();

  TextColumn get phone => text().nullable()();

  TextColumn get type =>
      text().withDefault(const Constant('customer'))();

  TextColumn get address => text().nullable()();

  TextColumn get notes => text().nullable()();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// 2. Workers
class Workers extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text().withLength(min: 1, max: 100)();

  TextColumn get phone => text().nullable()();

  TextColumn get workType => text().nullable()();

  TextColumn get paymentType =>
      text().withDefault(const Constant('daily'))();

  TextColumn get notes => text().nullable()();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// 3. Projects
class Projects extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get partyId => integer().references(Parties, #id)();

  TextColumn get name => text().withLength(min: 1, max: 150)();

  TextColumn get description => text().nullable()();

  // Amounts are stored in paise to avoid decimal rounding errors.
  IntColumn get projectAmountPaise =>
      integer().nullable()();

  TextColumn get status =>
      text().withDefault(const Constant('running'))();

  DateTimeColumn get startDate =>
      dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get completedAt => dateTime().nullable()();

  DateTimeColumn get archivedAt => dateTime().nullable()();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// 4. Workers assigned to projects
class ProjectWorkers extends Table {
  IntColumn get projectId =>
      integer().references(Projects, #id)();

  IntColumn get workerId =>
      integer().references(Workers, #id)();

  DateTimeColumn get assignedAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {projectId, workerId};
}

// 5. Payments
class Payments extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get projectId =>
      integer().references(Projects, #id)();

  // Party or worker associated with this transaction.
  IntColumn get partyId =>
      integer().nullable().references(Parties, #id)();

  IntColumn get workerId =>
      integer().nullable().references(Workers, #id)();

  // received or paid
  TextColumn get paymentType => text()();

  IntColumn get amountPaise => integer()();

  TextColumn get paymentMethod =>
      text().withDefault(const Constant('cash'))();

  DateTimeColumn get paymentDate =>
      dateTime().withDefault(currentDateAndTime)();

  TextColumn get note => text().nullable()();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// 6. Bills and Expenses
class BillsAndExpenses extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get projectId =>
      integer().references(Projects, #id)();

  // bill or expense
  TextColumn get entryType => text()();

  TextColumn get title => text().withLength(min: 1, max: 150)();

  IntColumn get amountPaise => integer()();

  TextColumn get description => text().nullable()();

  DateTimeColumn get entryDate =>
      dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// Main DAYBOOK Database
@DriftDatabase(
  tables: [
    Parties,
    Workers,
    Projects,
    ProjectWorkers,
    Payments,
    BillsAndExpenses,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'daybook'));

  @override
  int get schemaVersion => 1;
}
