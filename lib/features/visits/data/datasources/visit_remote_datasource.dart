import 'package:dio/dio.dart';
import 'package:fieldbook/core/errors/exceptions.dart';
import 'package:fieldbook/core/errors/failures.dart';
import 'package:fieldbook/core/network/api_client.dart';
import 'package:fieldbook/features/visits/data/models/visit_sync_request.dart';
import 'package:fieldbook/features/visits/domain/entities/visit.dart';

class VisitRemoteDatasource {
  VisitRemoteDatasource(this.client);
  final ApiClient client;
  Future<void> send(Visit visit) async {
    final request = VisitSyncRequest(
      id: visit.id,
      shopName: visit.shopName,
      outcome: visit.outcome.name,
      note: visit.note,
      createdAt: visit.createdAt.toUtc().toIso8601String(),
      photoAttached: visit.photoPath != null,
    );
    try {
      final acknowledgement = await client.submit(visit.id, visit.id, request);
      if (acknowledgement.id != visit.id) throw const InvalidAcknowledgement();
    } on DioException catch (error) {
      final status = error.response?.statusCode;
      throw SyncFailure(status == null || status >= 500 || status == 408 || status == 429);
    }
  }
}
