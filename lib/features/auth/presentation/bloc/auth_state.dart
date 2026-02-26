import 'package:equatable/equatable.dart';

import '../../domain/entities/user.dart';

/// All states emitted by [AuthBloc].
sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// Initial state — before any auth action.
final class AuthInitial extends AuthState {
  const AuthInitial();
}

/// Emitted while a login / register request is in progress.
final class AuthLoading extends AuthState {
  const AuthLoading();
}

/// Emitted when login or register succeeds.
final class AuthSuccess extends AuthState {
  final User user;

  const AuthSuccess(this.user);

  @override
  List<Object?> get props => [user];
}

/// Emitted when login or register fails.
final class AuthFailure extends AuthState {
  final String message;

  const AuthFailure(this.message);

  @override
  List<Object?> get props => [message];
}

/// Emitted after a successful logout.
final class AuthLoggedOut extends AuthState {
  const AuthLoggedOut();
}
