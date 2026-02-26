/// Thrown by the remote data source when the API returns an error response.
class ServerException implements Exception {
  final String message;

  const ServerException(this.message);

  @override
  String toString() => 'ServerException: $message';
}

/// Thrown when there is no internet connection or request times out.
class ConnectionException implements Exception {
  final String message;

  const ConnectionException([this.message = 'No internet connection.']);

  @override
  String toString() => 'ConnectionException: $message';
}
