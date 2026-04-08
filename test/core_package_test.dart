import 'package:flutter_test/flutter_test.dart';

import 'package:core_package/core_package.dart';

void main() {
  test('exports core network symbols', () {
    const request = NetworkRequest(path: '/health', method: HttpMethod.get);
    const response = NetworkResponse(
      statusCode: 200,
      headers: {'content-type': 'application/json'},
      body: '{"ok":true}',
    );

    expect(request.path, '/health');
    expect(response.statusCode, 200);
  });

  test('network exception string rendering is meaningful', () {
    const exception = NetworkHttpError(
      statusCode: 404,
      body: 'not found',
      headers: {'x-trace-id': 'abc'},
    );

    expect(exception.toString(), 'NetworkHttpError(404, body: not found)');
  });
}
