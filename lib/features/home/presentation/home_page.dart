import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/auth/presentation/login_page.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('home')),
      body: Center(
        child: Column(
          children: [
            TextButton(onPressed: () => Get.back(), child: Text('data')),

            Text(Get.arguments.toString()),
            TextButton(
              onPressed: () => Get.dialog(Dialog(child: Text('data'))),
              child: Text('data'),
            ),
          ],
        ),
      ),
    );
  }
}
