import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fieldbook/core/database/app_database.dart';
import 'package:fieldbook/features/visits/data/repositories/visit_repository.dart';
import 'package:fieldbook/features/visits/domain/usecases/sync_service.dart';
import 'package:fieldbook/features/visits/data/datasources/visit_remote_datasource.dart';
import 'package:fieldbook/core/network/api_client.dart';
import 'package:fieldbook/core/network/mock_api_adapter.dart';

import 'package:fieldbook/features/visits/domain/entities/visit.dart';

void main() {
  late AppDatabase database;
  late MockApiAdapter api;
  late VisitRepository repository;
  late SyncService sync;

  setUp(() {
    database = AppDatabase(executor: NativeDatabase.memory());
    api = MockApiAdapter(latency: Duration.zero);
    repository = VisitRepository(
      database,
      VisitRemoteDatasource(ApiClient(Dio()..httpClientAdapter = api)),
    );
    sync = SyncService(repository);
  });

  tearDown(() async {
    sync.dispose();
    await database.closeDatabase();
  });

  test('successful synchronization marks the local visit synced', () async {
    await repository.create(
      shopName: 'Corner Shop',
      outcome: VisitOutcome.interested,
      note: 'Met owner',
    );
    await sync.synchronize();
    expect((await repository.unsynced()), isEmpty);
  });

  test(
    'failed synchronization preserves the visit and retry succeeds',
    () async {
      api.failNextRequest = true;
      await repository.create(
        shopName: 'Market',
        outcome: VisitOutcome.orderPlaced,
        note: 'Order recorded',
      );
      await sync.synchronize();
      final failed = (await repository.unsynced()).single;
      expect(failed.syncStatus, SyncStatus.failed);
      expect(failed.note, 'Order recorded');
      expect(failed.syncAttempts, 1);
      await sync.synchronize(manual: true);
      expect((await repository.unsynced()), isEmpty);
      final saved = (await repository.watchToday().first).single;
      expect(saved.syncAttempts, 2);
      expect(saved.id, failed.id);
      expect(saved.syncedAt, isNotNull);
    },
  );
  test(
    'active retry timer drains a transient failure without another trigger',
    () async {
      api.failNextRequest = true;
      await repository.create(
        shopName: 'Bakery',
        outcome: VisitOutcome.interested,
        note: '',
      );
      await sync.synchronize();
      final rows = await repository
          .watchToday()
          .firstWhere((rows) => rows.single.syncStatus == SyncStatus.synced)
          .timeout(const Duration(seconds: 6));
      expect(rows.single.syncAttempts, 2);
      expect(api.ids, {rows.single.id});
    },
  );

  test('deleting a pending visit removes it from the sync queue', () async {
    await repository.create(
      shopName: 'Deleted Shop',
      outcome: VisitOutcome.shopClosed,
      note: 'No longer operating',
    );
    final visit = (await repository.watchToday().first).single;

    await repository.delete(visit);
    await sync.synchronize();

    expect(await repository.watchToday().first, isEmpty);
    expect(api.ids, isEmpty);
  });
}
