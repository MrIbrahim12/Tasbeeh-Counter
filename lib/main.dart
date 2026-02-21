import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tasbeeh/view/home_Screen.dart';
import 'package:tasbeeh/view/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Tasbeeh Counter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: false),
      home: const SplashScreen(),
    );
  }
}
