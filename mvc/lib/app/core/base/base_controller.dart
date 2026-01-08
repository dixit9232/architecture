import 'dart:async';
import 'package:get/get.dart';
import '../network/api_state.dart';
import '../error/error_handler.dart';
import '../error/failures.dart';

/// Base controller with common functionality
/// All module controllers should extend this
abstract class BaseController extends GetxController {
  /// Reactive loading state
  final RxBool _isLoading = false.obs;
  bool get isLoading => _isLoading.value;
  set isLoading(bool value) => _isLoading.value = value;

  /// Reactive error message
  final RxnString _errorMessage = RxnString();
  String? get errorMessage => _errorMessage.value;
  set errorMessage(String? value) => _errorMessage.value = value;

  /// Stream subscriptions for cleanup
  final List<StreamSubscription> _subscriptions = [];

  /// Timer references for cleanup
  final List<Timer> _timers = [];

  /// Add a stream subscription for automatic disposal
  void addSubscription(StreamSubscription subscription) {
    _subscriptions.add(subscription);
  }

  /// Add a timer for automatic disposal
  void addTimer(Timer timer) {
    _timers.add(timer);
  }

  /// Execute an async operation with loading state management
  Future<ApiState<T>> executeAsync<T>({
    required Future<T> Function() operation,
    Duration? timeout,
  }) async {
    isLoading = true;
    errorMessage = null;

    try {
      final Future<T> future = operation();
      final T result = timeout != null
          ? await future.timeout(timeout)
          : await future;

      isLoading = false;
      return ApiState.success(result);
    } on TimeoutException {
      isLoading = false;
      const failure = TimeoutFailure(message: 'Operation timed out');
      errorMessage = ErrorHandler.getErrorMessage(failure);
      return ApiState.error(errorMessage!);
    } catch (e, stackTrace) {
      isLoading = false;
      ErrorHandler.logError(e, stackTrace);
      final failure = ErrorHandler.handleException(e);
      errorMessage = ErrorHandler.getErrorMessage(failure);
      return ApiState.error(errorMessage!);
    }
  }

  /// Create a stream with timeout and error handling
  Stream<T> createManagedStream<T>({
    required Stream<T> Function() streamFactory,
    Duration? timeout,
    void Function(T)? onData,
    void Function(dynamic)? onError,
    void Function()? onDone,
  }) {
    Stream<T> stream = streamFactory();

    if (timeout != null) {
      stream = stream.timeout(timeout);
    }

    final subscription = stream.listen(
      onData,
      onError: (error) {
        ErrorHandler.logError(error);
        onError?.call(error);
      },
      onDone: onDone,
    );

    addSubscription(subscription);
    return stream;
  }

  /// Create a periodic timer with auto-cleanup
  Timer createPeriodicTimer(Duration duration, void Function(Timer) callback) {
    final timer = Timer.periodic(duration, callback);
    addTimer(timer);
    return timer;
  }

  /// Create a one-shot timer with auto-cleanup
  Timer createTimer(Duration duration, void Function() callback) {
    final timer = Timer(duration, callback);
    addTimer(timer);
    return timer;
  }

  /// Clear error state
  void clearError() {
    errorMessage = null;
  }

  @override
  void onClose() {
    // Cancel all stream subscriptions
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _subscriptions.clear();

    // Cancel all timers
    for (final timer in _timers) {
      timer.cancel();
    }
    _timers.clear();

    super.onClose();
  }
}
