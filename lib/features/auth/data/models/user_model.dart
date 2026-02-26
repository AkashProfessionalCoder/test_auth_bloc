import '../../domain/entities/user.dart';

/// Data-layer model — extends [User] entity and adds JSON serialization.
///
/// The `reqres.in` API returns login/register responses like:
/// ```json
/// { "id": 4, "token": "QpwL5tpe83ilfN2..." }
/// ```
/// For demo purposes we store the email from the request, since
/// the real API mirrors a subset of fields.
class UserModel extends User {
  const UserModel({
    required super.id,
    required super.email,
    required super.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json, {String email = ''}) {
    return UserModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      email: email,
      token: (json['token'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'email': email, 'token': token};
  }
}
