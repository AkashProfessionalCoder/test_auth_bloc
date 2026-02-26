import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/user.dart';
import '../repository/auth_repo.dart';

/// Use-case: register a new user account.
///
/// Returns [User] on success, [Failure] on error.
class RegisterUseCase implements UseCase<User, RegisterParams> {
  final AuthRepository _repository;

  const RegisterUseCase(this._repository);

  @override
  Future<Either<Failure, User>> call(RegisterParams params) {
    return _repository.register(email: params.email, password: params.password);
  }
}

/// Parameters required by [RegisterUseCase].
class RegisterParams {
  final String email;
  final String password;

  const RegisterParams({required this.email, required this.password});
}
