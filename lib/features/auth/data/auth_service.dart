import 'package:dio/dio.dart';
import 'package:flutter_application_1/core/network/auth_interceptor.dart';
import 'package:flutter_application_1/features/auth/data/auth_response.dart';

class AuthService {
  static const String _base = 'https://api.escuelajs.co/api/v1';
  static final Dio _dio = Dio(BaseOptions(baseUrl: _base));

  Future<AuthResponse> login(String email, String password) async {
    try {
      final res = await _dio.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );

      if (res.statusCode == 200 || res.statusCode == 201) {
        return AuthResponse.fromJson(res.data);
      } else {
        throw Exception("Unexpected response: ${res.statusCode}");
      }
    } on DioException catch (e) {
      // Return readable error
      throw Exception(e.response?.data['message'] ?? 'Network error');
    } catch (e) {
      throw Exception('Unknown error: $e');
    }
  }
}
