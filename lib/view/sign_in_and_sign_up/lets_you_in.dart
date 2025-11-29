import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:helia/ui_helper/custom_back_arrow_button.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_text.dart';

class LetsYouIn extends StatefulWidget {
  const LetsYouIn({super.key});

  @override
  State<LetsYouIn> createState() => _LetsYouInState();
}

class _LetsYouInState extends State<LetsYouIn> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 68,),
            Align(
                alignment: Alignment.topLeft,
                child: BackArrowButton()),
            SizedBox(height: 60,),
            Center(child: MyText(text: 'Let’s you in', fontWeight: FontWeight.w700, fontSize: 40, color: MyColors.black)),
            SizedBox(height: 60,),
            layout('assets/images/sign_in/Frame.svg', 'Continue with Facebook'),
            SizedBox(height: 10,),
            layout('assets/images/sign_in/Frame (1).svg', 'Continue with Google'),
            SizedBox(height: 10,),
            layout('assets/images/sign_in/Frame (2).svg', 'Continue with Apple'),
            SizedBox(height: 40,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                    width: 130,
                    child: Divider(color: MyColors.greyFour,)),
                SizedBox(width: 10,),
                MyText(text: 'or', fontWeight: FontWeight.w600, fontSize: 18, color: MyColors.darkGreyTwo),
                SizedBox(width: 10,),
                SizedBox(
                    width: 130,
                    child: Divider(color: MyColors.greyFour,)),
              ],
            ),
            SizedBox(height: 40,),
            Button(text: 'Sign in with password',onTapped: (){
              Get.toNamed('/SignIn');
            },),
            SizedBox(height: 50,),
               InkWell(
                 onTap: (){
                   Get.toNamed('/SignUp');
                 },
                 borderRadius: BorderRadius.circular(5),
                 child: SizedBox(
                   height: 30,
                   width: 230,
                   child: Center(
                     child: RichText(text: TextSpan(children: [
                       TextSpan(text: 'Don’t have an account? ',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,fontFamily: 'Urbanist',color: MyColors.darkGrey)),
                       TextSpan(text: 'Sign up',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,fontFamily: 'Urbanist',color: MyColors.primary)),
                     ])),
                   ),
                 ),
               ),
            SizedBox(height: 50,),
          ],
        ),
      ),
    );
  }
  Widget layout(String image,String text){
    return InkWell(
      onTap: (){},
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 60,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.fromBorderSide(BorderSide(color: MyColors.greyFour)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(image),
            SizedBox(width: 12,),
            MyText(text: text, fontWeight: FontWeight.w600, fontSize: 16, color: MyColors.black),
          ],
        ),
      ),
    );
  }
}
