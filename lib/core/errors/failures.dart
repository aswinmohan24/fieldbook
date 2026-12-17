class SyncFailure implements Exception {
  const SyncFailure(this.retryable);
  final bool retryable;
}
