import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import 'auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final Dio _dio;

  AuthRepositoryImpl(this._dio);

  @override
  Future<LoginResponse?> login(String pin) async {
    try {
      final response = await _dio.post(
        '/api/auth/login',
        data: {'pin': pin},
      );
      if (response.statusCode == 200) {
        final data = LoginResponse.fromJson(response.data);
        await DioClient.saveToken(data.token);
        return data;
      }
      return null;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        return null;
      }
      rethrow;
    }
  }

  @override
  Future<UsuarioMe?> getMe() async {
    try {
      final response = await _dio.get('/api/auth/me');
      if (response.statusCode == 200) {
        return UsuarioMe.fromJson(response.data);
      }
      return null;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        return null;
      }
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    await DioClient.clearToken();
  }
}
