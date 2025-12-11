import 'package:flutter_application_1/features/auth/data/auth_repository.dart';
import 'package:get/get.dart';
import '../data/auth_service.dart';

enum LoginState { idle, loading, success, failed }

class LoginController extends GetxController {
  final AuthRepository repo;
  LoginController(this.repo);

  final loginState = LoginState.idle.obs;
  final errorMessage = ''.obs;

  Future<void> login(String email, String password) async {
    loginState.value = LoginState.loading;
    errorMessage.value = '';

    try {
      await repo.login(email, password);
      loginState.value = LoginState.success;
    } catch (e) {
      errorMessage.value = e.toString();
      loginState.value = LoginState.failed;
    }
  }

  final isPasswordvisible = false.obs;
  void togglePasswordVisibility() {
    isPasswordvisible.value = !isPasswordvisible.value;
  }
}
