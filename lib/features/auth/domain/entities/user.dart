import 'package:equatable/equatable.dart';

/// Pure domain entity — has NO dependency on Flutter or any framework.
class User extends Equatable {
  final int id;
  final String email;
  final String token;

  const User({required this.id, required this.email, required this.token});

  @override
  List<Object?> get props => [id, email, token];
}
