import 'dart:typed_data';
import 'dart:convert';
import 'package:dio/dio.dart';

class MockApiAdapter implements HttpClientAdapter {
  bool timeoutNextRequest = false, serverErrorNextRequest = false;
  final ids = <String>{};
  bool failNextRequest = false;
  MockApiAdapter({this.latency = const Duration(milliseconds: 350)});
  final Duration latency;
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await Future<void>.delayed(latency);
    if (timeoutNextRequest) {
      timeoutNextRequest = false;
      throw DioException(
        requestOptions: options,
        type: DioExceptionType.receiveTimeout,
      );
    }
    if (serverErrorNextRequest) {
      serverErrorNextRequest = false;
      return ResponseBody.fromString('{}', 503);
    }
    if (failNextRequest) {
      failNextRequest = false;
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'Offline simulation',
      );
    }
    final id = options.headers['Idempotency-Key'];
    if (id is! String || id.isEmpty) return ResponseBody.fromString('{}', 422);
    ids.add(id);
    return ResponseBody.fromString(
      jsonEncode({'id': id}),
      200,
      headers: {
        'content-type': ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
