/// Abstract class defining network connectivity check interface.
/// Implementations should provide actual network connectivity logic.
abstract class NetworkInfo {
  /// Returns true if the device has internet connectivity.
  Future<bool> get isConnected;

  /// Stream of connectivity changes.
  Stream<bool> get onConnectivityChanged;
}

/// Dummy implementation of NetworkInfo for development purposes.
/// Replace with actual implementation using connectivity_plus package.
class DummyNetworkInfo implements NetworkInfo {
  @override
  Future<bool> get isConnected async {
    // Simulate network check delay
    await Future.delayed(const Duration(milliseconds: 100));
    // Always return true for dummy implementation
    return true;
  }

  @override
  Stream<bool> get onConnectivityChanged async* {
    // Simulate initial connected state
    yield true;
  }
}
