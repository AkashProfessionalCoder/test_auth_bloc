import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../entities/user.dart';

/// Abstract contract that defines what the auth feature can do.
/// The data layer provides the implementation.
abstract interface class AuthRepository {
  /// Logs in a user with [email] and [password].
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  });

  /// Registers a new user with [email] and [password].
  Future<Either<Failure, User>> register({
    required String email,
    required String password,
  });
}
