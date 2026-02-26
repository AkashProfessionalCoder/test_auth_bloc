import 'package:dio/dio.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/user_model.dart';

/// Contract for remote auth data operations.
abstract interface class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});
  Future<UserModel> register({required String email, required String password});
}

/// Dio-backed implementation of [AuthRemoteDataSource].
///
/// All errors from Dio are caught and rethrown as typed exceptions
/// so the repository layer can convert them into [Failure]s.
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio;

  const AuthRemoteDataSourceImpl(this._dio);

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.login,
        data: {'email': email, 'password': password},
      );

      return UserModel.fromJson(
        response.data as Map<String, dynamic>,
        email: email,
      );
    } on DioException catch (e) {
      throw ServerException(_parseDioError(e));
    } catch (_) {
      throw const ConnectionException();
    }
  }

  @override
  Future<UserModel> register({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.register,
        data: {'email': email, 'password': password},
      );

      return UserModel.fromJson(
        response.data as Map<String, dynamic>,
        email: email,
      );
    } on DioException catch (e) {
      throw ServerException(_parseDioError(e));
    } catch (_) {
      throw const ConnectionException();
    }
  }

  String _parseDioError(DioException e) {
    if (e.response != null) {
      final data = e.response!.data;
      if (data is Map && data.containsKey('error')) {
        return data['error'].toString();
      }
      return 'Server error (${e.response!.statusCode})';
    }
    return e.message ?? 'Unexpected error';
  }
}
