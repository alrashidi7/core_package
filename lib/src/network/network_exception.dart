import 'package:meta/meta.dart';

/// Failure modes for [NetworkClient.send] — use `switch` for exhaustive handling.
@immutable
sealed class NetworkException implements Exception {
  const NetworkException();

  @override
  String toString() => switch (this) {
        NetworkTimeout() => 'NetworkTimeout',
        NetworkNoConnection() => 'NetworkNoConnection',
        NetworkBadCertificate() => 'NetworkBadCertificate',
        NetworkCancelled() => 'NetworkCancelled',
        NetworkHttpError(:final statusCode, :final body) =>
          'NetworkHttpError($statusCode, body: $body)',
        NetworkUnknown(:final message, :final cause) =>
          'NetworkUnknown($message, cause: $cause)',
      };
}

/// Request exceeded configured time limits.
final class NetworkTimeout extends NetworkException {
  const NetworkTimeout();
}

/// Device appears offline or host unreachable.
final class NetworkNoConnection extends NetworkException {
  const NetworkNoConnection();
}

/// TLS / certificate validation failed.
final class NetworkBadCertificate extends NetworkException {
  const NetworkBadCertificate();
}

/// Request was aborted (e.g. cancellation token).
final class NetworkCancelled extends NetworkException {
  const NetworkCancelled();
}

/// Server responded with a non-success status (if you choose to throw instead of returning).
///
/// Some teams return [NetworkResponse] for 4xx/5xx and only throw for transport errors;
/// here we expose it so the **app** implementation can map Dio/http behavior consistently.
final class NetworkHttpError extends NetworkException {
  const NetworkHttpError({
    required this.statusCode,
    required this.body,
    this.headers = const {},
  });

  final int statusCode;
  final String? body;
  final Map<String, String> headers;
}

/// Anything that does not fit the categories above.
final class NetworkUnknown extends NetworkException {
  const NetworkUnknown(this.message, [this.cause]);

  final String message;
  final Object? cause;
}
