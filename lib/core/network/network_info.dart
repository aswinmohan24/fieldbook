import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkInfo {
  NetworkInfo([Connectivity? connectivity])
    : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;
  StreamSubscription<List<ConnectivityResult>>? _subscription;
  final _controller = StreamController<bool>.broadcast();
  bool _connected = true;

  bool get isConnected => _connected;
  Stream<bool> get status => _controller.stream;

  Future<void> start() async {
    _connected = await _readStatus();
    _controller.add(_connected);
    _subscription = _connectivity.onConnectivityChanged.listen((results) {
      _connected = results.any((result) => result != ConnectivityResult.none);
      _controller.add(_connected);
    });
  }

  Future<bool> _readStatus() async {
    final results = await _connectivity.checkConnectivity();
    return results.any((result) => result != ConnectivityResult.none);
  }

  Future<void> dispose() async {
    await _subscription?.cancel();
    await _controller.close();
  }
}
