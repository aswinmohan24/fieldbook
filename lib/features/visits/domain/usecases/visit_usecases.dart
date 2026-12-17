import '../entities/visit.dart';
import '../repositories/visit_repository.dart';

class WatchTodayVisits {
  const WatchTodayVisits(this.repository);
  final VisitRepositoryContract repository;
  Stream<List<Visit>> call() => repository.watchToday();
}

class CreateVisit {
  const CreateVisit(this.repository);
  final VisitRepositoryContract repository;
  Future<void> call({
    required String shopName,
    required VisitOutcome outcome,
    required String note,
    String? photoPath,
  }) => repository.create(
    shopName: shopName,
    outcome: outcome,
    note: note,
    photoPath: photoPath,
  );
}
