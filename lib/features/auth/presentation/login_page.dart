import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/auth/data/auth_local_storage.dart';
import 'package:flutter_application_1/features/auth/data/auth_repository.dart';
import 'package:flutter_application_1/features/auth/data/auth_service.dart';
import 'package:flutter_application_1/features/home/presentation/home_page.dart';
import 'package:get/get.dart';
import 'package:flutter_application_1/features/auth/presentation/login_controller.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final loginController = Get.put(
    LoginController(AuthRepository(AuthLocalStorage(), AuthService())),
  );

  @override
  Widget build(BuildContext context) {
    ever(loginController.loginState, (LoginState loginState) {
      if (loginState == LoginState.success) Get.offAllNamed('/home');
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 20),

            Obx(() {
              return TextField(
                controller: passwordController,
                obscureText: loginController.isPasswordvisible.value,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.lock),

                  suffixIcon: IconButton(
                    icon: Icon(
                      loginController.isPasswordvisible.value
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () {
                      loginController.togglePasswordVisibility();
                    },
                  ),
                ),
              );
            }),
            const SizedBox(height: 20),

            Obx(() {
              final state = loginController.loginState.value;

              return SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: state == LoginState.loading
                      ? null
                      : () {
                          loginController.login(
                            emailController.text.trim(),
                            passwordController.text.trim(),
                          );
                        },
                  child: _buildButtonChild(state),
                ),
              );
            }),

            // Error message
            Obx(() {
              if (loginController.errorMessage.isEmpty) return SizedBox();
              return Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  loginController.errorMessage.value,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildButtonChild(LoginState state) {
    switch (state) {
      case LoginState.idle:
        return const Text("Login");
      case LoginState.loading:
        return const SizedBox(
          height: 20,
          width: 20,
          child: CircularProgressIndicator(strokeWidth: 2),
        );
      case LoginState.success:
        return const Text("Success");
      case LoginState.failed:
        return const Text("Failed");
    }
  }
}
