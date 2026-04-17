import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

const String _baseUrl = 'http://localhost:8080/api/v1';
const _storage = FlutterSecureStorage();

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(
    baseUrl: _baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 15),
    headers: {'Content-Type': 'application/json'},
  ));

  // Auth interceptor: attach JWT token to every request
  dio.interceptors.add(InterceptorsWrapper(
    onRequest: (options, handler) async {
      final token = await _storage.read(key: 'access_token');
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
      handler.next(options);
    },
    onError: (error, handler) async {
      // 401 → try refresh token
      if (error.response?.statusCode == 401) {
        final refreshed = await _refreshToken(dio);
        if (refreshed) {
          final token = await _storage.read(key: 'access_token');
          error.requestOptions.headers['Authorization'] = 'Bearer $token';
          final response = await dio.fetch(error.requestOptions);
          return handler.resolve(response);
        }
      }
      handler.next(error);
    },
  ));

  return dio;
});

Future<bool> _refreshToken(Dio dio) async {
  try {
    final refreshToken = await _storage.read(key: 'refresh_token');
    if (refreshToken == null) return false;

    final response = await dio.post('/auth/refresh',
        data: {'refreshToken': refreshToken});
    await _storage.write(key: 'access_token', value: response.data['accessToken']);
    return true;
  } catch (_) {
    return false;
  }
}
