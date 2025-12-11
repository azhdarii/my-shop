import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/routes/routes.dart';
import 'package:get/get_navigation/get_navigation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      title: "shop",
      initialRoute: '/login',
      debugShowCheckedModeBanner: false,
      unknownRoute: MyPages.unknownPage,
      getPages: MyPages.pages,
    );
  }
}
