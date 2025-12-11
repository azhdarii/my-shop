import 'package:flutter_application_1/core/widgets/unknown_page.dart';
import 'package:flutter_application_1/features/auth/presentation/login_page.dart';
import 'package:flutter_application_1/features/home/presentation/home_page.dart';
import 'package:get/get_navigation/get_navigation.dart';

class MyPages {
  static final unknownPage = GetPage(
    name: '/unknown',
    page: () => UnknownPage(),
  );

  static final pages = [
    // Define your routes
    GetPage(name: '/login', page: () => LoginPage()),
    GetPage(name: '/home', page: () => HomePage()),
  ];
}
