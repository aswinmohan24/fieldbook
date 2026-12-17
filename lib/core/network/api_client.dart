import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../features/visits/data/models/visit_sync_request.dart';

part 'api_client.g.dart';

@RestApi()
abstract class ApiClient {
  factory ApiClient(Dio dio) = _ApiClient;

  @PUT('/visits/{id}')
  Future<VisitAcknowledgement> submit(
    @Path('id') String id,
    @Header('Idempotency-Key') String idempotencyKey,
    @Body() VisitSyncRequest request,
  );
}
