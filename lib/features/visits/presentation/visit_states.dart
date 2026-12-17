import 'package:freezed_annotation/freezed_annotation.dart';
import '../domain/entities/visit.dart';

part 'visit_states.freezed.dart';

@freezed
sealed class VisitState with _$VisitState {
  const factory VisitState.initial() = VisitInitial;
  const factory VisitState.loading() = VisitLoading;
  const factory VisitState.loaded(List<Visit> visits) = VisitLoaded;
  const factory VisitState.failure(String message, {List<Visit>? visits}) =
      VisitFailure;
}
