import 'dart:async';
import 'package:get/get.dart';

import '../error/app_exception.dart';
import '../state/api_state.dart';

/// Base ViewModel class that all feature ViewModels should extend
/// Provides common functionality for state management, error handling,
/// and lifecycle management
abstract class BaseViewModel extends GetxController {
  /// Observable API state for tracking async operations
  final Rx<ApiState<dynamic>> _apiState = ApiState<dynamic>.idle().obs;
  ApiState<dynamic> get apiState => _apiState.value;

  /// Loading state helper
  final RxBool isLoading = false.obs;

  /// Error message holder
  final RxnString errorMessage = RxnString();

  /// Stream subscriptions to be disposed
  final List<StreamSubscription> _subscriptions = [];

  /// Execute an async operation with automatic state management
  Future<T?> executeAsync<T>({
    required Future<T> Function() operation,
    Function(T)? onSuccess,
    Function(AppException)? onError,
    bool showLoading = true,
  }) async {
    try {
      if (showLoading) {
        isLoading.value = true;
        _apiState.value = ApiState<T>.loading();
      }
      errorMessage.value = null;

      final result = await operation();
      
      _apiState.value = ApiState<T>.success(result);
      onSuccess?.call(result);
      
      return result;
    } on AppException catch (e) {
      _apiState.value = ApiState<T>.error(e);
      errorMessage.value = e.message;
      onError?.call(e);
      return null;
    } catch (e) {
      final exception = AppException.unexpected(e.toString());
      _apiState.value = ApiState<T>.error(exception);
      errorMessage.value = exception.message;
      onError?.call(exception);
      return null;
    } finally {
      if (showLoading) {
        isLoading.value = false;
      }
    }
  }

  /// Subscribe to a stream with automatic cleanup
  StreamSubscription<T> subscribeToStream<T>({
    required Stream<T> stream,
    required Function(T) onData,
    Function(dynamic)? onError,
    Function()? onDone,
    Duration? timeout,
  }) {
    Stream<T> targetStream = stream;
    
    if (timeout != null) {
      targetStream = stream.timeout(
        timeout,
        onTimeout: (sink) {
          sink.addError(AppException.timeout('Stream timed out'));
        },
      );
    }

    final subscription = targetStream.listen(
      onData,
      onError: (error) {
        if (error is AppException) {
          errorMessage.value = error.message;
          onError?.call(error);
        } else {
          final exception = AppException.unexpected(error.toString());
          errorMessage.value = exception.message;
          onError?.call(exception);
        }
      },
      onDone: onDone,
    );

    _subscriptions.add(subscription);
    return subscription;
  }

  /// Cancel a specific subscription
  void cancelSubscription(StreamSubscription subscription) {
    subscription.cancel();
    _subscriptions.remove(subscription);
  }

  /// Cancel all subscriptions
  void cancelAllSubscriptions() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _subscriptions.clear();
  }

  /// Clear error state
  void clearError() {
    errorMessage.value = null;
    if (_apiState.value.isError) {
      _apiState.value = ApiState<dynamic>.idle();
    }
  }

  /// Reset to initial state
  void resetState() {
    isLoading.value = false;
    errorMessage.value = null;
    _apiState.value = ApiState<dynamic>.idle();
  }

  @override
  void onClose() {
    cancelAllSubscriptions();
    super.onClose();
  }
}
