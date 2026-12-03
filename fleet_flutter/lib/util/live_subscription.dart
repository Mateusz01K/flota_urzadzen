import 'dart:async';

/// Server stream subscription that renews itself.
///
/// When the WebSocket connection drops (server restart, no network), it tries
/// to reload the data every [retryDelay] ([onReconnect]). The stream is opened
/// again only after the reload succeeds, so the panel never shows stale data
/// or an old error message.
class LiveSubscription<T> {
  LiveSubscription({
    required this.open,
    required this.onData,
    required this.onReconnect,
    required this.onLiveChanged,
    this.retryDelay = const Duration(seconds: 3),
  });

  final Stream<T> Function() open;
  final void Function(T value) onData;

  /// Reloads the data. Returns `true` on success.
  final Future<bool> Function() onReconnect;
  final void Function(bool live) onLiveChanged;
  final Duration retryDelay;

  StreamSubscription<T>? _subscription;
  Timer? _retry;
  bool _closed = false;

  void start() {
    if (_closed) return;
    _subscription?.cancel();
    _subscription = open().listen(
      onData,
      onError: (Object _) => _scheduleRetry(),
      onDone: _scheduleRetry,
      cancelOnError: true,
    );
    onLiveChanged(true);
  }

  void _scheduleRetry() {
    if (_closed) return;
    onLiveChanged(false);
    _retry?.cancel();
    _retry = Timer(retryDelay, () async {
      if (_closed) return;
      if (await onReconnect()) {
        start();
      } else {
        _scheduleRetry();
      }
    });
  }

  void close() {
    _closed = true;
    _retry?.cancel();
    _subscription?.cancel();
  }
}
