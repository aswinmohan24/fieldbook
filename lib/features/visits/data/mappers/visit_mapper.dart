import 'package:fieldbook/core/database/app_database.dart' as db;
import 'package:fieldbook/features/visits/domain/entities/visit.dart' as domain;

List<domain.Visit> mapVisits(List<db.Visit> rows) => rows
    .map(
      (row) => domain.Visit(
        id: row.id,
        shopName: row.shopName,
        outcome: domain.VisitOutcome.values.byName(row.outcome),
        note: row.note,
        createdAt: row.createdAt,
        photoPath: db.readablePhotoPath(row.photoPath),
        syncStatus: domain.SyncStatus.values.byName(row.syncStatus),
        syncAttempts: row.syncAttempts,
        lastSyncAttempt: row.lastSyncAttempt,
        syncedAt: row.syncedAt,
      ),
    )
    .toList();
