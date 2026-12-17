import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:fieldbook/core/di/injection_container.dart';
import 'package:fieldbook/app.dart';

import 'package:fieldbook/core/database/app_database.dart';
import 'package:fieldbook/core/network/network_info.dart';
import 'package:fieldbook/features/visits/data/repositories/visit_repository.dart';
import 'package:fieldbook/features/visits/domain/usecases/sync_service.dart';
import 'package:fieldbook/features/visits/data/datasources/visit_remote_datasource.dart';
import 'package:fieldbook/core/network/api_client.dart';
import 'package:fieldbook/core/network/mock_api_adapter.dart';

void main() {
  testWidgets('shows the visits home screen', (tester) async {
    final database = AppDatabase(executor: NativeDatabase.memory());
    final repository = VisitRepository(
      database,
      VisitRemoteDatasource(
        ApiClient(Dio()..httpClientAdapter = MockApiAdapter()),
      ),
    );
    getIt.registerSingleton(database);
    getIt.registerSingleton(repository);
    getIt.registerSingleton(NetworkInfo());
    getIt.registerSingleton(SyncService(repository));
    await tester.pumpWidget(const FieldbookApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Today’s visits'), findsOneWidget);
    expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
    await database.closeDatabase();
    await getIt.reset();
  });
}
