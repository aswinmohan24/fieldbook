import 'dart:async';
import 'package:fieldbook/features/visits/domain/repositories/visit_repository.dart';
import 'package:fieldbook/features/visits/domain/entities/visit.dart';

class SyncService {
  SyncService(this.repository, {this.isConnected});
  final VisitRepositoryContract repository;
  final bool Function()? isConnected;
  Future<void>? _flight;
  bool _again = false, _force = false;
  Timer? _timer;
  Future<void> synchronize({bool manual = false}) {
    _again = true;
    _force = _force || manual;
    return _flight ??= _drain().whenComplete(() {
      _flight = null;
    });
  }

  Future<void> _drain() async {
    do {
      _again = false;
      final force = _force;
      _force = false;
      _timer?.cancel();
      if (isConnected?.call() == false) return;
      DateTime? earliest;
      for (final visit in await repository.unsynced()) {
        if (isConnected?.call() == false) return;
        final last = visit.lastSyncAttempt;
        if (!force && visit.syncStatus == SyncStatus.failed && last != null) {
          final due = last.add(_delay(visit.syncAttempts));
          if (due.isAfter(DateTime.now())) {
            if (earliest == null || due.isBefore(earliest)) earliest = due;
            continue;
          }
        }
        await repository.markSyncing(visit);
        try {
          await repository.synchronize(visit);
        } catch (_) {
          await repository.markFailed(visit);
          final due = DateTime.now().add(_delay(visit.syncAttempts + 1));
          if (earliest == null || due.isBefore(earliest)) earliest = due;
          continue;
        }
        await repository.markSynced(visit);
      }
      if (earliest != null) {
        _timer = Timer(
          earliest.difference(DateTime.now()),
          () => unawaited(synchronize()),
        );
      }
    } while (_again);
  }

  Duration _delay(int attempts) =>
      Duration(seconds: 2 << (attempts - 1).clamp(0, 7));
  void dispose() => _timer?.cancel();
}
