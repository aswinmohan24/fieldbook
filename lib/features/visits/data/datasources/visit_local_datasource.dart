import 'dart:io';

import 'package:fieldbook/core/utils/validators.dart';
import 'package:fieldbook/core/utils/date_time_utils.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:fieldbook/features/visits/data/mappers/visit_mapper.dart';
import 'package:fieldbook/core/database/app_database.dart' as db;
import 'package:fieldbook/features/visits/domain/entities/visit.dart' as domain;

class VisitLocalDatasource {
  VisitLocalDatasource(this._database);

  final db.AppDatabase _database;

  final _uuid = const Uuid();

  Stream<List<domain.Visit>> watchToday() {
    final (start, end) = localDayBounds(DateTime.now());
    return _database.watchToday(start, end).map(mapVisits);
  }

  Future<void> create({
    required String shopName,
    required domain.VisitOutcome outcome,
    required String note,
    String? photoPath,
  }) {
    if (validateShopName(shopName) != null) {
      throw ArgumentError('Enter a shop name');
    }
    return _database.insertVisit(
      db.VisitsCompanion.insert(
        id: _uuid.v4(),
        shopName: shopName,
        outcome: outcome.name,
        note: Value(note),
        createdAt: DateTime.now(),
        photoPath: Value(photoPath),
        syncStatus: 'pending',
      ),
    );
  }

  Future<List<domain.Visit>> unsynced() async =>
      mapVisits(await _database.unsynced());

  Future<void> delete(domain.Visit visit) async {
    final deletedRows = await _database.deleteVisit(visit.id);
    if (deletedRows == 0) {
      throw StateError('Visit was not found locally.');
    }
    if (visit.photoPath != null) {
      try {
        final photo = File(visit.photoPath!);
        if (await photo.exists()) await photo.delete();
      } catch (_) {
        // The visit is already deleted. A missing photo must not reverse that result.
      }
    }
  }

  Future<void> markSyncing(domain.Visit visit) => _database.updateSync(
    visit.id,
    status: 'syncing',
    attempts: visit.syncAttempts + 1,
    lastAttempt: DateTime.now(),
  );

  Future<void> markSynced(domain.Visit visit) => _database.updateSync(
    visit.id,
    status: 'synced',
    attempts: visit.syncAttempts + 1,
    syncedAt: DateTime.now(),
  );

  Future<void> markFailed(domain.Visit visit) => _database.updateSync(
    visit.id,
    status: 'failed',
    attempts: visit.syncAttempts + 1,
    lastAttempt: DateTime.now(),
  );
}
