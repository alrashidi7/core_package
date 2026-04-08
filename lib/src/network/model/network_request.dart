import 'package:meta/meta.dart';

import '../http_method.dart';

/// Describes one outbound HTTP call in a library-agnostic way.
///
/// [path] is usually relative to a base URL configured in the app layer (e.g. `/v1/users`).
@immutable
class NetworkRequest {
  const NetworkRequest({
    required this.path,
    required this.method,
    this.headers,
    this.queryParameters,
    this.body,
  });

  final String path;
  final HttpMethod method;
  final Map<String, String>? headers;
  final Map<String, String>? queryParameters;

  /// JSON-serializable payload (Map, List, String, etc.) — the app implementation decides encoding.
  final Object? body;
}
