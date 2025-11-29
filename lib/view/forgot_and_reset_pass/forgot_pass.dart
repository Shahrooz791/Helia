import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/forgot_pass_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';

import '../../ui_helper/custom_back_arrow_button.dart';
import '../../ui_helper/custom_text.dart';

class ForgotPass extends StatefulWidget {
  const ForgotPass({super.key});

  @override
  State<ForgotPass> createState() => _ForgotPassState();
}

class _ForgotPassState extends State<ForgotPass> {

  final ForgotPassController forgotPassController = Get.put(ForgotPassController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            SizedBox(height: 68),
            Row(
              children: [
                BackArrowButton(),
                MyText(
                  text: 'Forgot Password',
                  fontWeight: FontWeight.w400,
                  fontSize: 22,
                  color: MyColors.black,
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                    height: 220,
                    width: 220,
                    child: Image(image: AssetImage('assets/images/forgot_pass/Group.png'))),
              ],
            ),
            SizedBox(height: 20),
            MyText(text: 'Select which contact details should we use to reset your password', fontWeight: FontWeight.w400, fontSize: 13, color: MyColors.black),
            SizedBox(height: 20),
            Obx(() {
              return  InkWell(
                onTap: (){
                  forgotPassController.border.value = 1;
                },
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  height: 110,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.fromBorderSide(BorderSide(color: forgotPassController.border == 1 ?  MyColors.primary : MyColors.greyFour)),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 15,),
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: AssetImage('assets/images/forgot_pass/Auto Layout Horizontal (1).png'),
                      ),
                      SizedBox(width: 20,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyText(text: 'via SMS:', fontWeight: FontWeight.w500, fontSize: 14, color: MyColors.greyFive),
                          SizedBox(height: 4,),
                          MyText(text: '+1 111 ******99', fontWeight: FontWeight.w700, fontSize: 14, color: MyColors.black),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },),
            SizedBox(height: 20),
            Obx(() {
              return InkWell(
                onTap: (){
                  forgotPassController.border.value = 2;
                },
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  height: 110,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.fromBorderSide(BorderSide(color: forgotPassController.border == 2 ?  MyColors.primary : MyColors.greyFour)),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 15,),
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: AssetImage('assets/images/forgot_pass/Auto Layout Horizontal (2).png'),
                      ),
                      SizedBox(width: 20,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyText(text: 'via Email:', fontWeight: FontWeight.w500, fontSize: 14, color: MyColors.greyFive),
                          SizedBox(height: 4,),
                          MyText(text: 'dan***in@yourdomain.com', fontWeight: FontWeight.w700, fontSize: 13, color: MyColors.black),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },),
            SizedBox(height: 30),
            Button(text: 'Continue',onTapped: (){
              Get.toNamed('/OtpFilled');
            },),
          ],
        ),
      ),
    );
  }
}
