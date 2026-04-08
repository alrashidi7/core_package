import 'network_exception.dart';
import 'model/network_request.dart';
import 'model/network_response.dart';

abstract interface class NetworkClient {
  /// Performs [request] and returns a [NetworkResponse], or throws [NetworkException].
  Future<NetworkResponse> send(NetworkRequest request);
}
