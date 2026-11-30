import 'dart:async';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

class NetworkConnectivityService with WidgetsBindingObserver {
  NetworkConnectivityService._();

  static final NetworkConnectivityService instance =
      NetworkConnectivityService._();

  final Connectivity _connectivity = Connectivity();
  final StreamController<bool> _controller =
      StreamController<bool>.broadcast();

  bool _isConnected = true;
  StreamSubscription<List<ConnectivityResult>>? _subscription;
  Timer? _debounceDisconnectTimer;
  Timer? _recoveryTimer;
  bool _isObserverRegistered = false;
  bool _isProbing = false;

  bool get isConnected => _isConnected;
  Stream<bool> get onConnectivityChanged => _controller.stream;

  /// Fast, low-overhead probe to verify actual internet access.
  /// Uses raw TCP socket to public DNS (1.1.1.1 / 8.8.8.8) on port 53.
  /// Bypasses DNS resolution, zero SSL handshake, and works reliably
  /// even when iOS NWPathMonitor heuristics are delayed or in simulator.
  static Future<bool> probeRealInternet() async {
    if (kIsWeb || Platform.environment.containsKey('FLUTTER_TEST')) {
      return true;
    }
    try {
      final socket = await Socket.connect(
        '1.1.1.1',
        53,
        timeout: const Duration(milliseconds: 1200),
      );
      socket.destroy();
      return true;
    } catch (_) {
      try {
        final socket = await Socket.connect(
          '8.8.8.8',
          53,
          timeout: const Duration(milliseconds: 1200),
        );
        socket.destroy();
        return true;
      } catch (_) {
        // Fallback to HTTP 204 endpoint (standard Android/Chrome check)
        try {
          final client = HttpClient()
            ..connectionTimeout = const Duration(milliseconds: 1800);
          final req = await client.getUrl(
            Uri.parse('http://connectivitycheck.gstatic.com/generate_204'),
          );
          final res = await req.close();
          client.close();
          return res.statusCode == 204 ||
              (res.statusCode >= 200 && res.statusCode < 400);
        } catch (_) {
          return false;
        }
      }
    }
  }

  /// Helper to determine if connectivity_plus reports any active connection
  bool _hasConnection(List<ConnectivityResult> results) {
    if (results.isEmpty) return false;
    return results.any(
      (r) =>
          r == ConnectivityResult.wifi ||
          r == ConnectivityResult.mobile ||
          r == ConnectivityResult.ethernet ||
          r == ConnectivityResult.vpn ||
          r == ConnectivityResult.other,
    );
  }

  void initialize() {
    _subscription?.cancel();
    _debounceDisconnectTimer?.cancel();
    _stopRecoveryPolling();

    if (!_isObserverRegistered) {
      try {
        WidgetsBinding.instance.addObserver(this);
        _isObserverRegistered = true;
      } catch (_) {}
    }

    try {
      _subscription = _connectivity.onConnectivityChanged
          .handleError((Object error) {
            _handleConnectionChange(true);
          })
          .listen(
            (results) async {
              final hasAdapter = _hasConnection(results);
              if (hasAdapter) {
                // Adapter is present; probe to verify real internet access
                final isOnline = await probeRealInternet();
                if (isOnline) {
                  _handleConnectionChange(true);
                } else {
                  _handleConnectionChange(false);
                }
              } else {
                _handleConnectionChange(false);
              }
            },
            onError: (Object error) {
              _handleConnectionChange(true);
            },
            cancelOnError: false,
          );
    } catch (_) {
      _isConnected = true;
    }

    // Initial silent check
    Future.delayed(const Duration(milliseconds: 300), () {
      checkConnectivity();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Re-check internet immediately when returning to the app
      testRealConnection();
    }
  }

  /// Report from app HTTP / Supabase layer that a real network request succeeded
  void reportSuccessfulConnection() {
    if (!_isConnected) {
      _handleConnectionChange(true);
    }
  }

  /// Report from app HTTP / Supabase layer that a request failed due to no internet
  void reportConnectionFailure() {
    if (_isConnected) {
      _handleConnectionChange(false);
    }
  }

  /// Actively checks connectivity and returns current state
  Future<bool> checkConnectivity({bool forceProbe = false}) async {
    if (_isProbing) return _isConnected;
    _isProbing = true;
    try {
      final isOnline = await probeRealInternet();
      _handleConnectionChange(isOnline);
      return isOnline;
    } catch (_) {
      return _isConnected;
    } finally {
      _isProbing = false;
    }
  }

  /// Fast probe used when user taps banner to retry
  Future<bool> testRealConnection() async {
    final isOnline = await probeRealInternet();
    _handleConnectionChange(isOnline);
    return isOnline;
  }

  void _handleConnectionChange(bool connected) {
    if (connected) {
      _debounceDisconnectTimer?.cancel();
      _debounceDisconnectTimer = null;
      _stopRecoveryPolling();
      final wasOffline = !_isConnected;
      _isConnected = true;
      if (wasOffline && !_controller.isClosed) {
        _controller.add(true);
      }
    } else {
      if (!_isConnected) return; // Already marked offline
      _debounceDisconnectTimer?.cancel();
      _debounceDisconnectTimer = Timer(const Duration(milliseconds: 800), () async {
        final stillOnline = await probeRealInternet();
        if (stillOnline) {
          _isConnected = true;
          return;
        }

        if (!_controller.isClosed && _isConnected) {
          _isConnected = false;
          _controller.add(false);
          _startRecoveryPolling();
        }
      });
    }
  }

  /// While offline, poll periodically every 1.5 seconds so that the instant
  /// the internet returns, the app recovers automatically and immediately.
  void _startRecoveryPolling() {
    _recoveryTimer?.cancel();
    _recoveryTimer = Timer.periodic(
      const Duration(milliseconds: 1500),
      (_) async {
        final isOnline = await probeRealInternet();
        if (isOnline) {
          _handleConnectionChange(true);
        }
      },
    );
  }

  void _stopRecoveryPolling() {
    _recoveryTimer?.cancel();
    _recoveryTimer = null;
  }

  void dispose() {
    if (_isObserverRegistered) {
      try {
        WidgetsBinding.instance.removeObserver(this);
      } catch (_) {}
      _isObserverRegistered = false;
    }
    _debounceDisconnectTimer?.cancel();
    _debounceDisconnectTimer = null;
    _stopRecoveryPolling();
    _subscription?.cancel();
    _subscription = null;
    if (!_controller.isClosed) {
      _controller.close();
    }
  }
}
