import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

class Visits extends Table {
  TextColumn get id => text()();
  TextColumn get shopName => text()();
  TextColumn get outcome => text()();
  TextColumn get note => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get photoPath => text().nullable()();
  TextColumn get syncStatus => text()();
  IntColumn get syncAttempts => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastSyncAttempt => dateTime().nullable()();
  DateTimeColumn get syncedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(tables: [Visits])
class AppDatabase extends _$AppDatabase {
  AppDatabase({QueryExecutor? executor})
    : super(executor ?? driftDatabase(name: 'fieldbook'));

  @override
  int get schemaVersion => 1;

  Stream<List<Visit>> watchToday(DateTime start, DateTime end) {
    return (select(visits)
          ..where(
            (row) =>
                row.createdAt.isBiggerOrEqualValue(start) &
                row.createdAt.isSmallerThanValue(end),
          )
          ..orderBy([(row) => OrderingTerm.desc(row.createdAt)]))
        .watch();
  }

  Future<List<Visit>> unsynced() {
    return (select(visits)
          ..where((row) => row.syncStatus.isNotIn(['synced']))
          ..orderBy([(row) => OrderingTerm.asc(row.createdAt)]))
        .get();
  }

  Future<void> insertVisit(VisitsCompanion visit) => into(visits).insert(visit);

  Future<int> deleteVisit(String id) =>
      (delete(visits)..where((row) => row.id.equals(id))).go();

  Future<void> updateSync(
    String id, {
    required String status,
    required int attempts,
    DateTime? lastAttempt,
    DateTime? syncedAt,
  }) {
    return (update(visits)..where((row) => row.id.equals(id))).write(
      VisitsCompanion(
        syncStatus: Value(status),
        syncAttempts: Value(attempts),
        lastSyncAttempt: lastAttempt == null
            ? const Value.absent()
            : Value(lastAttempt),
        syncedAt: Value(syncedAt),
      ),
    );
  }

  Future<void> recoverInterrupted() async {
    await (update(visits)..where((row) => row.syncStatus.equals('syncing')))
        .write(const VisitsCompanion(syncStatus: Value('pending')));
  }

  Future<void> closeDatabase() => close();
}

String? readablePhotoPath(String? path) {
  if (path == null || !File(path).existsSync()) return null;
  return path;
}
