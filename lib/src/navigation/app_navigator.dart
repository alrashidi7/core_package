abstract class AppNavigator {
  Future<void> push(String route, {Object? arguments});
  Future<void> pushReplacement(String route, {Object? arguments});
  Future<void> pushRemovement(String route, {Object? arguments});
  Future<void> pop();
  Future<void> popUntil(String route, {Object? arguments});
}
