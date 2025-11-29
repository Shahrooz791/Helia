import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:helia/Routes.dart';
import 'package:helia/view/on_boarding/splash_screen_one.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      home: SplashScreenOne(),
      getPages: getPages,
    );
  }
}
