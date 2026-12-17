import 'package:freezed_annotation/freezed_annotation.dart';
import '../domain/entities/visit.dart';

part 'visit_events.freezed.dart';

@freezed
sealed class VisitEvent with _$VisitEvent {
  const factory VisitEvent.load() = LoadVisits;
  const factory VisitEvent.save({
    required String shopName,
    required VisitOutcome outcome,
    required String note,
    String? photoPath,
  }) = SaveVisit;
  const factory VisitEvent.retrySync() = RetryVisitSync;
}
