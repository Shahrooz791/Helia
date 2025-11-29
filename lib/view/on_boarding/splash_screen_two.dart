import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_text.dart';
import 'package:helia/view/on_boarding/onboarding.dart';

class SplashScreenTwo extends StatefulWidget {
  const SplashScreenTwo({super.key});

  @override
  State<SplashScreenTwo> createState() => _SplashScreenTwoState();
}

class _SplashScreenTwoState extends State<SplashScreenTwo> {


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Timer(Duration(seconds: 3), (){
      Get.toNamed('/Onboarding');
    });

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/onboarding/Image.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              height: 550,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    'assets/images/onboarding/Rectangle (1).png',
                  ),
                  fit: BoxFit.fill,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    text: 'Welcome to 👋',
                    fontWeight: FontWeight.w700,
                    fontSize: 35,
                    color: MyColors.white,
                  ),
                  MyText(
                    text: 'Helia',
                    fontWeight: FontWeight.w900,
                    fontSize: 80,
                    color: MyColors.primary,
                  ),
                  MyText(
                    text:
                        'The best hotel booking in this century to accompany your vacation',
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: MyColors.white,
                  ),
                  SizedBox(height: 48),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
