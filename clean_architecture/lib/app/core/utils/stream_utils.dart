import 'dart:async';

import '../error/failures.dart';
import '../result/result.dart';

/// Utility class for handling stream operations safely.
class StreamUtils {
  StreamUtils._();

  /// Creates a periodic timer stream that emits values at specified intervals.
  static Stream<int> periodicTimer({
    required Duration interval,
    int? maxCount,
  }) async* {
    int count = 0;
    while (maxCount == null || count < maxCount) {
      await Future.delayed(interval);
      yield count++;
    }
  }

  /// Creates a countdown timer stream.
  static Stream<int> countdown({
    required int from,
    Duration interval = const Duration(seconds: 1),
  }) async* {
    for (int i = from; i >= 0; i--) {
      yield i;
      if (i > 0) {
        await Future.delayed(interval);
      }
    }
  }

  /// Wraps a stream in Result type for safe error handling.
  static Stream<Result<T>> guardStream<T>(Stream<T> stream) {
    return stream
        .map<Result<T>>((data) => Success(data))
        .handleError(
          (error) => Error<T>(UnknownFailure(message: error.toString())),
        );
  }

  /// Creates a single-shot delayed emission stream.
  static Stream<T> delayedEmit<T>(T value, Duration delay) async* {
    await Future.delayed(delay);
    yield value;
  }

  /// Creates a stream that emits after a delay and then completes.
  static Stream<void> delayedComplete(Duration delay) async* {
    await Future.delayed(delay);
    yield null;
  }

  /// Combines multiple streams into one, emitting the latest values.
  static Stream<List<T>> combineLatest<T>(List<Stream<T>> streams) {
    if (streams.isEmpty) return const Stream.empty();

    final values = List<T?>.filled(streams.length, null);
    final hasEmitted = List<bool>.filled(streams.length, false);
    final controller = StreamController<List<T>>.broadcast();

    final subscriptions = <StreamSubscription<T>>[];

    for (int i = 0; i < streams.length; i++) {
      final subscription = streams[i].listen(
        (value) {
          values[i] = value;
          hasEmitted[i] = true;
          if (hasEmitted.every((e) => e)) {
            controller.add(values.cast<T>());
          }
        },
        onError: controller.addError,
        onDone: () {
          if (subscriptions.every((s) => s.isPaused)) {
            controller.close();
          }
        },
      );
      subscriptions.add(subscription);
    }

    controller.onCancel = () {
      for (final subscription in subscriptions) {
        subscription.cancel();
      }
    };

    return controller.stream;
  }
}
