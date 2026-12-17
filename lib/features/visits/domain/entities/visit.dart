import 'package:fieldbook/features/visits/domain/enums/visit_types.dart';
export '../enums/visit_types.dart';

class Visit {
  const Visit({
    required this.id,
    required this.shopName,
    required this.outcome,
    required this.note,
    required this.createdAt,
    required this.photoPath,
    required this.syncStatus,
    required this.syncAttempts,
    this.lastSyncAttempt,
    this.syncedAt,
  });

  final String id;
  final String shopName;
  final VisitOutcome outcome;
  final String note;
  final DateTime createdAt;
  final String? photoPath;
  final SyncStatus syncStatus;
  final int syncAttempts;
  final DateTime? lastSyncAttempt;
  final DateTime? syncedAt;
}
