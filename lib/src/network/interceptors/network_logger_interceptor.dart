import 'dart:async';

import '../model/network_request.dart';
import '../model/network_response.dart';
import '../network_exception.dart';
import '../network_interceptor.dart';

final class NetworkLoggerInterceptor implements NetworkInterceptor {
  NetworkLoggerInterceptor({
    this.logRequestHeaders = true,
    this.logRequestBody = false,
    this.logResponseHeaders = false,
    this.logResponseBody = false,
    this.maxBodyChars = 2000,
    this.redactHeaderNames = const {
      'authorization',
      'cookie',
      'set-cookie',
      'x-api-key',
    },
  });

  final bool logRequestHeaders;
  final bool logRequestBody;
  final bool logResponseHeaders;
  final bool logResponseBody;
  final int maxBodyChars;
  final Set<String> redactHeaderNames;

  @override
  FutureOr<NetworkRequest> onRequest(NetworkRequest request) {
    return request;
  }

  @override
  FutureOr<NetworkResponse> onResponse(
    NetworkResponse response, {
    required NetworkRequest request,
  }) {
    return response;
  }

  @override
  FutureOr<NetworkException> onError(
    NetworkException exception, {
    required NetworkRequest request,
  }) {
    return exception;
  }
}
