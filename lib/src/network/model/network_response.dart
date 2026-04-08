import 'package:meta/meta.dart';

/// Raw HTTP result after a successful transport-level completion.
///
/// Features or data layer parse [body] (e.g. `jsonDecode`) into DTOs.
@immutable
class NetworkResponse {
  const NetworkResponse({
    required this.statusCode,
    required this.headers,
    required this.body,
  });

  final int statusCode;
  final Map<String, String> headers;

  /// Response body as a string (often JSON). Empty string if none.
  final String body;
}
