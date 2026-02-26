/// Base class for all failures in the application.
/// Used with [fpdart]'s Either type in domain and data layers.
sealed class Failure {
  final String message;

  const Failure(this.message);
}

/// Thrown when there is a server-side error (4xx / 5xx responses).
final class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

/// Thrown when there is no internet connection or a connection timeout.
final class ConnectionFailure extends Failure {
  const ConnectionFailure([super.message = 'No internet connection.']);
}

/// Thrown when there is a local / cache related failure.
final class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Cache error.']);
}
