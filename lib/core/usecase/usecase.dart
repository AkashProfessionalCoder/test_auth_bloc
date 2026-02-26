import 'package:fpdart/fpdart.dart';

import '../error/failures.dart';

/// Base interface for all use-cases.
///
/// [Type]   — the success return type.
/// [Params] — the input parameter object.
abstract interface class UseCase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}

/// Sentinel used when a use-case requires no input parameters.
class NoParams {
  const NoParams();
}
