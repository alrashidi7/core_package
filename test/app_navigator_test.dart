import 'package:core_package/core_package.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('AppNavigator contract can be implemented and used', () async {
    final navigator = _FakeNavigator();

    await navigator.push('/login', arguments: {'source': 'test'});
    await navigator.push('/register', arguments: {'source': 'test'});
    await navigator.push('/verify_otp', arguments: {'source': 'test'});
    await navigator.pushRemovement('/home', arguments: {'source': 'test'});
    await navigator.pushReplacement('/details');
    await navigator.pop();

    expect(navigator.calls, <String>[
      'push:/login:{source: test}',
      'push:/register:{source: test}',
      'push:/verify_otp:{source: test}',
      'remove:/home:{source: test}',
      'replace:/details:null',
      'pop',
    ]);
  });
}

final class _FakeNavigator implements AppNavigator {
  final List<String> calls = <String>[];

  @override
  Future<void> pop() async {
    calls.add('pop');
  }

  @override
  Future<void> push(String route, {Object? arguments}) async {
    calls.add('push:$route:$arguments');
  }

  @override
  Future<void> pushReplacement(String route, {Object? arguments}) async {
    calls.add('replace:$route:$arguments');
  }

  @override
  Future<void> popUntil(String route, {Object? arguments}) async {
    calls.add('pop_until:$route:$arguments');
  }

  @override
  Future<void> pushRemovement(String route, {Object? arguments}) async {
    calls.add('remove:$route:$arguments');
  }
}
