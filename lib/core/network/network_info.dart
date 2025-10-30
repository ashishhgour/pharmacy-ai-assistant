import 'package:connectivity_plus/connectivity_plus.dart';
import '../utils/logger.dart';

class NetworkInfo {
  final Connectivity _connectivity;

  NetworkInfo(this._connectivity);

  // Check if device is connected to internet
  Future<bool> get isConnected async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      final isConnected = connectivityResult != ConnectivityResult.none;

      Logger.instance.network(
        'Network status: $connectivityResult, Connected: $isConnected',
      );
      return isConnected;
    } catch (e) {
      Logger.instance.error('Failed to check network connectivity', e);
      return false;
    }
  }

  // Check if device is connected to WiFi
  Future<bool> get isConnectedToWifi async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      final isWifi = connectivityResult == ConnectivityResult.wifi;

      Logger.instance.network('WiFi status: $isWifi');
      return isWifi;
    } catch (e) {
      Logger.instance.error('Failed to check WiFi connectivity', e);
      return false;
    }
  }

  // Check if device is connected to mobile data
  Future<bool> get isConnectedToMobile async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      final isMobile = connectivityResult == ConnectivityResult.mobile;

      Logger.instance.network('Mobile data status: $isMobile');
      return isMobile;
    } catch (e) {
      Logger.instance.error('Failed to check mobile connectivity', e);
      return false;
    }
  }

  // Check if device is connected to ethernet
  Future<bool> get isConnectedToEthernet async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      final isEthernet = connectivityResult == ConnectivityResult.ethernet;

      Logger.instance.network('Ethernet status: $isEthernet');
      return isEthernet;
    } catch (e) {
      Logger.instance.error('Failed to check ethernet connectivity', e);
      return false;
    }
  }

  // Get current connectivity result
  Future<ConnectivityResult> get connectivityResult async {
    try {
      final result = await _connectivity.checkConnectivity();
      Logger.instance.network('Current connectivity: $result');
      return result;
    } catch (e) {
      Logger.instance.error('Failed to get connectivity result', e);
      return ConnectivityResult.none;
    }
  }

  // Get connectivity stream
  Stream<ConnectivityResult> get connectivityStream {
    Logger.instance.network('Listening to connectivity changes');
    return _connectivity.onConnectivityChanged;
  }

  // Check if connection is stable (has been connected for a certain duration)
  Future<bool> isConnectionStable({
    Duration minDuration = const Duration(seconds: 5),
  }) async {
    try {
      if (!await isConnected) return false;

      // Wait for the minimum duration
      await Future.delayed(minDuration);

      // Check if still connected
      return await isConnected;
    } catch (e) {
      Logger.instance.error('Failed to check connection stability', e);
      return false;
    }
  }

  // Get network type as string
  Future<String> get networkType async {
    try {
      final result = await connectivityResult;
      switch (result) {
        case ConnectivityResult.wifi:
          return 'WiFi';
        case ConnectivityResult.mobile:
          return 'Mobile Data';
        case ConnectivityResult.ethernet:
          return 'Ethernet';
        case ConnectivityResult.bluetooth:
          return 'Bluetooth';
        case ConnectivityResult.vpn:
          return 'VPN';
        case ConnectivityResult.other:
          return 'Other';
        case ConnectivityResult.none:
          return 'No Connection';
      }
    } catch (e) {
      Logger.instance.error('Failed to get network type', e);
      return 'Unknown';
    }
  }

  // Check if connection is fast enough (basic check)
  Future<bool> isConnectionFast() async {
    try {
      if (!await isConnected) return false;

      // Basic check: WiFi and Ethernet are considered fast
      final result = await connectivityResult;
      return result == ConnectivityResult.wifi ||
          result == ConnectivityResult.ethernet;
    } catch (e) {
      Logger.instance.error('Failed to check connection speed', e);
      return false;
    }
  }

  // Wait for connection
  Future<void> waitForConnection({
    Duration timeout = const Duration(seconds: 30),
  }) async {
    try {
      Logger.instance.network('Waiting for connection...');

      if (await isConnected) {
        Logger.instance.network('Already connected');
        return;
      }

      // Wait for connection with timeout
      await connectivityStream
          .where((result) => result != ConnectivityResult.none)
          .first
          .timeout(timeout);

      Logger.instance.network('Connection established');
    } catch (e) {
      Logger.instance.error('Failed to wait for connection', e);
      throw Exception('Connection timeout');
    }
  }

  // Check if offline mode should be enabled
  Future<bool> shouldUseOfflineMode() async {
    try {
      final isConnected = await this.isConnected;
      final isStable = await isConnectionStable();

      // Use offline mode if not connected or connection is unstable
      return !isConnected || !isStable;
    } catch (e) {
      Logger.instance.error('Failed to determine offline mode', e);
      return true; // Default to offline mode on error
    }
  }
}

