import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/user.dart';
import '../repository/auth_repo.dart';

/// Use-case: log in an existing user.
///
/// Returns [User] on success, [Failure] on error.
class LoginUseCase implements UseCase<User, LoginParams> {
  final AuthRepository _repository;

  const LoginUseCase(this._repository);

  @override
  Future<Either<Failure, User>> call(LoginParams params) {
    return _repository.login(email: params.email, password: params.password);
  }
}

/// Parameters required by [LoginUseCase].
class LoginParams {
  final String email;
  final String password;

  const LoginParams({required this.email, required this.password});
}
