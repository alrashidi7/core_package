# core_package

`core_package` contains app-agnostic contracts that let feature modules depend on stable interfaces while each project provides its own implementation.

This package currently focuses on:
- Network abstractions (`NetworkClient`, `NetworkRequest`, `NetworkResponse`, `NetworkException`)
- Navigation abstraction (`AppNavigator`)
- Interceptor contracts for request/response/error pipelines

## Why this package

Use this package to keep business and feature code reusable across applications:
- Features depend only on interfaces in this package
- Each app injects its own concrete implementation (Dio, http, go_router, Navigator, etc.)
- You can swap implementations without changing feature logic

## Usage

Import from the package root:

```dart
import 'package:core_package/core_package.dart';
```

Define app-specific implementations:

```dart
class DioNetworkClient implements NetworkClient {
  @override
  Future<NetworkResponse> send(NetworkRequest request) async {
    // map request -> Dio call, then map Dio response -> NetworkResponse
    throw UnimplementedError();
  }
}

class FlutterAppNavigator implements AppNavigator {
  @override
  Future<void> push(String route, {Object? arguments}) async {
    // delegate to Navigator or routing package
  }

  @override
  Future<void> pushReplacement(String route, {Object? arguments}) async {}

  @override
  Future<void> pop() async {}
}
```

Consume only abstractions in feature code:

```dart
final response = await networkClient.send(
  const NetworkRequest(path: '/users', method: HttpMethod.get),
);
```

## Testing

This package includes unit tests for:
- Network models and exception types
- Default interceptor behavior
- Navigator contract via a fake implementation
