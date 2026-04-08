import 'dart:async';

import 'network_exception.dart';
import 'model/network_request.dart';
import 'model/network_response.dart';

abstract class NetworkInterceptor {
  /// Inspect/modify the outgoing request.
  FutureOr<NetworkRequest> onRequest(NetworkRequest request) => request;

  /// Inspect/modify a successful response.
  FutureOr<NetworkResponse> onResponse(
    NetworkResponse response, {
    required NetworkRequest request,
  }) =>
      response;

  /// Inspect/modify an error before it is thrown.
  FutureOr<NetworkException> onError(
    NetworkException exception, {
    required NetworkRequest request,
  }) =>
      exception;
}

