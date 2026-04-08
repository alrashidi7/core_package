import 'package:core_package/core_package.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NetworkLoggerInterceptor', () {
    const request = NetworkRequest(path: '/posts', method: HttpMethod.get);
    const response = NetworkResponse(statusCode: 200, headers: {}, body: '');
    const exception = NetworkUnknown('unexpected');

    test('defaults are safe', () {
      final logger = NetworkLoggerInterceptor();

      expect(logger.logRequestHeaders, isTrue);
      expect(logger.logRequestBody, isFalse);
      expect(logger.logResponseHeaders, isFalse);
      expect(logger.logResponseBody, isFalse);
      expect(logger.maxBodyChars, 2000);
      expect(logger.redactHeaderNames, contains('authorization'));
    });

    test('acts as pass-through interceptor', () async {
      final logger = NetworkLoggerInterceptor();

      final requestResult = await logger.onRequest(request);
      final responseResult = await logger.onResponse(response, request: request);
      final errorResult = await logger.onError(exception, request: request);

      expect(identical(requestResult, request), isTrue);
      expect(identical(responseResult, response), isTrue);
      expect(identical(errorResult, exception), isTrue);
    });
  });
}
