import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/onboarding_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_text.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  List<String> image = [
    'assets/images/onboarding/Polygon.png',
    'assets/images/onboarding/Polygon (1).png',
    'assets/images/onboarding/Polygon (2).png',
  ];

  List<String> text = [
    "Let's    have the best vacation with us",
    "Travel made easy in your hands",
    "Let’s discover the world with us",
  ];

  final OnboardingController onboardingController = Get.put(OnboardingController());

  final PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 400),
            child: PageView.builder(
              onPageChanged: (value) {
                onboardingController.get(value);
              },
              physics: NeverScrollableScrollPhysics(),
              controller: pageController,
              itemCount: image.length,
              itemBuilder: (context, index) {
                return Container(
                  height: 900,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage(image[index])),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Obx(() => SizedBox(
                  width: 175,
                  child: MyText(
                    text: text[onboardingController.textIndex.value],
                    fontWeight: FontWeight.bold,
                    fontSize: 35,
                    color: MyColors.black,
                  ),
                ),),
                SizedBox(height: 10),
                MyText(
                  text:
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                  fontWeight: FontWeight.w400,
                  fontSize: 13,
                  color: MyColors.darkGreyTwo,
                ),
                SizedBox(height: 30,),
                Center(
                  child: SmoothPageIndicator(
                    effect: ExpandingDotsEffect(
                      dotHeight: 10,
                      dotWidth: 10,
                      activeDotColor: MyColors.primary,
                      dotColor: MyColors.greyThree,
                    ),
                    controller: pageController,
                    count: image.length,
                  ),
                ),
                SizedBox(height: 30,),
                Button(
                  text: 'Next',
                  onTapped: () {
                    if(onboardingController.textIndex < 2){
                      pageController.nextPage(
                        duration: Duration(milliseconds: 500),
                        curve: Curves.linear,
                      );
                    }else{
                      Get.toNamed('/LetsYouIn');
                    }
                  },
                ),
                SizedBox(height: 12,),
                Button(
                  text: 'Skip',
                  bg: MyColors.lightGreen,
                  textStyle: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: MyColors.primary,
                    fontFamily: 'Urbanist',
                  ),
                  onTapped: (){
                    Get.toNamed('/LetsYouIn');
                  },
                ),
                SizedBox(height: 40,),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
