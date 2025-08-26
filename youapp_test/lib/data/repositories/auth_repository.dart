import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';
import '../../core/storage/token_store.dart';

class AuthRepository {
  final Dio _dio;
  final TokenStore _store;
  AuthRepository(DioClient c, this._store) : _dio = c.dio;

  Future<void> register({
    required String email,
    required String username,
    required String password,
  }) async {
    await _dio.post('/api/register', data: {
      'email': email,
      'username': username,
      'password': password,
    });
  }

  Future<void> login({required String email, required String password}) async {
    final res = await _dio.post('/api/login', data: {'email': email, 'password': password});
    await _store.save(res.data['access_token'] as String);
  }

  Future<void> logout() => _store.clear();
}