import '../entities/visit.dart';

abstract interface class VisitRepositoryContract {
  Stream<List<Visit>> watchToday();
  Future<void> create({
    required String shopName,
    required VisitOutcome outcome,
    required String note,
    String? photoPath,
  });
  Future<List<Visit>> unsynced();
  Future<void> delete(Visit visit);
  Future<void> markSyncing(Visit visit);
  Future<void> markFailed(Visit visit);
  Future<void> markSynced(Visit visit);
  Future<void> synchronize(Visit visit);
}
