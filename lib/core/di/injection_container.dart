import '../constants/api_config.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:fieldbook/core/network/network_info.dart';
import 'package:fieldbook/features/visits/domain/usecases/sync_service.dart';
import 'package:fieldbook/features/visits/data/repositories/visit_repository.dart';
import 'package:fieldbook/core/network/api_client.dart';
import 'package:fieldbook/core/network/mock_api_adapter.dart';
import 'package:fieldbook/features/visits/data/datasources/visit_remote_datasource.dart';
import 'package:fieldbook/core/database/app_database.dart' as db;
import 'dart:async';

final getIt = GetIt.instance;
Future<void> initializeDependencies() async {
  final database = db.AppDatabase();
  await database.recoverInterrupted();
  final adapter = MockApiAdapter();
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConfig.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
    ),
  )..httpClientAdapter = adapter;
  final client = ApiClient(dio);
  final remote = VisitRemoteDatasource(client);
  final repository = VisitRepository(database, remote);
  final network = NetworkInfo();
  await network.start();
  final sync = SyncService(repository, isConnected: () => network.isConnected);
  getIt
    ..registerSingleton(database)
    ..registerSingleton(adapter)
    ..registerSingleton(dio)
    ..registerSingleton(client)
    ..registerSingleton(remote)
    ..registerSingleton(repository)
    ..registerSingleton(network)
    ..registerSingleton(sync);
  network.status.distinct().listen((online) {
    if (online) sync.synchronize();
  });
  unawaited(sync.synchronize());
}
