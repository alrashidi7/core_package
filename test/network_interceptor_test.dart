import 'package:core_package/core_package.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NetworkInterceptor default behavior', () {
    final interceptor = _PassthroughInterceptor();
    const request = NetworkRequest(path: '/users', method: HttpMethod.get);
    const response = NetworkResponse(
      statusCode: 200,
      headers: {'content-type': 'application/json'},
      body: '{}',
    );
    const exception = NetworkTimeout();

    test('onRequest returns same request', () async {
      final result = await interceptor.onRequest(request);
      expect(identical(result, request), isTrue);
    });

    test('onResponse returns same response', () async {
      final result = await interceptor.onResponse(response, request: request);
      expect(identical(result, response), isTrue);
    });

    test('onError returns same exception', () async {
      final result = await interceptor.onError(exception, request: request);
      expect(identical(result, exception), isTrue);
    });
  });
}

final class _PassthroughInterceptor extends NetworkInterceptor {}
