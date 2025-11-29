import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskapp/screens/home_screen.dart';
import 'package:taskapp/screens/login_screen.dart';
import 'package:taskapp/screens/post_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Machine Test',
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => LoginScreen()),
        GetPage(name: '/home', page: () => HomeScreen()),
        // route with id param (example: /post/3) and fallback to args
        GetPage(name: '/post/:id', page: () => PostDetailScreen()),
      ],
      theme: ThemeData(primarySwatch: Colors.blue),
    );
  }
}
