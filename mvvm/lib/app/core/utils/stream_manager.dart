import 'dart:async';

/// Utility class for managing streams with timeout and cancellation
class StreamManager {
  StreamManager._();

  /// Create a countdown timer stream
  static Stream<int> countdown(int seconds) {
    return Stream.periodic(
      const Duration(seconds: 1),
      (count) => seconds - count - 1,
    ).take(seconds);
  }

  /// Create a delayed single event stream
  static Stream<T> delayed<T>(T value, Duration delay) {
    return Stream.fromFuture(
      Future.delayed(delay, () => value),
    );
  }

  /// Create a periodic stream with a mapper
  static Stream<T> periodic<T>(
    Duration period,
    T Function(int count) mapper, {
    int? maxCount,
  }) {
    final stream = Stream.periodic(period, mapper);
    if (maxCount != null) {
      return stream.take(maxCount);
    }
    return stream;
  }

  /// Add timeout to any stream
  static Stream<T> withTimeout<T>(
    Stream<T> stream,
    Duration timeout, {
    void Function(EventSink<T> sink)? onTimeout,
  }) {
    return stream.timeout(
      timeout,
      onTimeout: onTimeout,
    );
  }

  /// Create a debounced stream
  static Stream<T> debounce<T>(Stream<T> stream, Duration duration) {
    Timer? timer;
    return stream.transform(
      StreamTransformer.fromHandlers(
        handleData: (data, sink) {
          timer?.cancel();
          timer = Timer(duration, () => sink.add(data));
        },
      ),
    );
  }

  /// Create a throttled stream
  static Stream<T> throttle<T>(Stream<T> stream, Duration duration) {
    DateTime? lastEmit;
    return stream.where((event) {
      final now = DateTime.now();
      if (lastEmit == null || now.difference(lastEmit!) >= duration) {
        lastEmit = now;
        return true;
      }
      return false;
    });
  }
}
