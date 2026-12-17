import 'package:fieldbook/features/visits/data/datasources/visit_local_datasource.dart';
import 'package:fieldbook/features/visits/data/datasources/visit_remote_datasource.dart';
import 'package:fieldbook/features/visits/domain/entities/visit.dart';
import 'package:fieldbook/features/visits/domain/repositories/visit_repository.dart';
import 'package:fieldbook/core/database/app_database.dart' show AppDatabase;

class VisitRepository implements VisitRepositoryContract {
  VisitRepository(AppDatabase database, this.remote)
    : local = VisitLocalDatasource(database);
  final VisitLocalDatasource local;
  final VisitRemoteDatasource remote;
  @override
  Stream<List<Visit>> watchToday() => local.watchToday();
  @override
  Future<void> create({
    required String shopName,
    required VisitOutcome outcome,
    required String note,
    String? photoPath,
  }) => local.create(
    shopName: shopName,
    outcome: outcome,
    note: note,
    photoPath: photoPath,
  );
  @override
  Future<List<Visit>> unsynced() => local.unsynced();
  @override
  Future<void> delete(Visit visit) => local.delete(visit);
  @override
  Future<void> markSyncing(Visit visit) => local.markSyncing(visit);
  @override
  Future<void> markSynced(Visit visit) => local.markSynced(visit);
  @override
  Future<void> markFailed(Visit visit) => local.markFailed(visit);
  @override
  Future<void> synchronize(Visit visit) => remote.send(visit);
}
