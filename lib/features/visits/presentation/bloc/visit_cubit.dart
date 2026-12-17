import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fieldbook/features/visits/domain/repositories/visit_repository.dart';
import 'package:fieldbook/features/visits/domain/usecases/sync_service.dart';
import 'package:fieldbook/features/visits/domain/entities/visit.dart';

class VisitsState {
  const VisitsState({
    this.visits = const [],
    this.loading = true,
    this.error,
    this.saving = false,
  });
  final List<Visit> visits;
  final bool loading;
  final String? error;
  final bool saving;

  VisitsState copyWith({
    List<Visit>? visits,
    bool? loading,
    String? error,
    bool clearError = false,
    bool? saving,
  }) => VisitsState(
    visits: visits ?? this.visits,
    loading: loading ?? this.loading,
    error: clearError ? null : error ?? this.error,
    saving: saving ?? this.saving,
  );
}

class VisitsCubit extends Cubit<VisitsState> {
  VisitsCubit(this._repository, this._sync) : super(const VisitsState()) {
    _subscription = _repository.watchToday().listen(
      (visits) => emit(state.copyWith(visits: visits, loading: false)),
      onError: (_) => emit(
        state.copyWith(loading: false, error: 'Visits could not be loaded.'),
      ),
    );
  }
  final VisitRepositoryContract _repository;
  final SyncService _sync;
  StreamSubscription<List<Visit>>? _subscription;

  Future<void> save({
    required String shopName,
    required VisitOutcome outcome,
    required String note,
    String? photoPath,
  }) async {
    if (state.saving) return;
    emit(state.copyWith(saving: true, clearError: true));
    try {
      await _repository.create(
        shopName: shopName,
        outcome: outcome,
        note: note,
        photoPath: photoPath,
      );
      unawaited(_sync.synchronize());
    } catch (_) {
      if (!isClosed) {
        emit(state.copyWith(error: 'Visit could not be saved locally.'));
      }
    } finally {
      if (!isClosed) emit(state.copyWith(saving: false));
    }
  }

  Future<void> retry() => _sync.synchronize(manual: true);

  Future<bool> delete(Visit visit) async {
    try {
      await _repository.delete(visit);
      return true;
    } catch (_) {
      if (!isClosed) {
        emit(state.copyWith(error: 'Visit could not be deleted.'));
      }
      return false;
    }
  }
  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
