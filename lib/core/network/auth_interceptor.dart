import 'package:dio/dio.dart';
import 'package:flutter_application_1/features/auth/data/auth_local_storage.dart';

class AuthInterceptor extends Interceptor {
  final AuthLocalStorage local;

  AuthInterceptor(this.local);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // TODO: implement onRequest
    final token = await local.readToken();

    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    return handler.next(options);
  }
}
