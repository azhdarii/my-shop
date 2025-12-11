import 'package:flutter_application_1/features/auth/data/auth_local_storage.dart';
import 'package:flutter_application_1/features/auth/data/auth_service.dart';

class AuthRepository {
  final AuthLocalStorage authLocalStorage;
  final AuthService authService;

  AuthRepository(this.authLocalStorage, this.authService);

  Future<bool> login(String email, String password) async {
    final auth = await authService.login(email, password);
    await authLocalStorage.saveToken(auth.accessToken);
    return true;
  }

  Future<bool> isLoggedIn() async {
    final token = await authLocalStorage.readToken();
    return token != null;
  }

  Future<void> logout() async {
    await authLocalStorage.deleteToken();
  }
}
