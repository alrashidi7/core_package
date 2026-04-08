/// HTTP verbs your app uses at the abstraction boundary.
///
/// Keeping this enum in Core avoids leaking a specific client library’s API into features.
enum HttpMethod {
  get,
  post,
  put,
  patch,
  delete,
}
