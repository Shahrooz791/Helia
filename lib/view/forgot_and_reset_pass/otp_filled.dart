import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:otp_pin_field/otp_pin_field.dart';
import '../../ui_helper/custom_back_arrow_button.dart';
import '../../ui_helper/custom_text.dart';

class OtpFilled extends StatefulWidget {
  const OtpFilled({super.key});

  @override
  State<OtpFilled> createState() => _OtpFilledState();
}

class _OtpFilledState extends State<OtpFilled> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: SingleChildScrollView(
        child: Padding(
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
              SizedBox(height: 200),
              MyText(
                text: 'Code has been send to +1 111 ******99',
                fontWeight: FontWeight.w400,
                fontSize: 16,
                color: MyColors.black,
              ),
              SizedBox(height: 40),
              OtpPinField(
                onChange: (str){},
                onSubmit: (str){},
                fieldHeight: 60,
                fieldWidth: 70,
                maxLength: 4,
                highlightBorder: true,
                textInputAction: TextInputAction.done,
                otpPinFieldDecoration: OtpPinFieldDecoration.custom,
                otpPinFieldInputType: OtpPinFieldInputType.none,
                otpPinFieldStyle: OtpPinFieldStyle(
                  activeFieldBackgroundColor: Color(0xffEDF9F2),
                  activeFieldBorderColor: MyColors.primary,
                  defaultFieldBackgroundColor: MyColors.grey,
                  defaultFieldBorderColor: MyColors.greyFour,
                  filledFieldBackgroundColor: MyColors.grey,
                  filledFieldBorderColor: MyColors.greyFour,
                  fieldBorderRadius: 12,
                ),
              ),
              SizedBox(height: 40),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Resend code in ',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: MyColors.black,
                      ),
                    ),
                    TextSpan(
                      text: '53 ',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: MyColors.primary,
                      ),
                    ),
                    TextSpan(
                      text: 's',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: MyColors.black,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 210),
              Button(
                text: 'Verify',
                onTapped: (){
                  Get.toNamed('/NewPass');
              },),
            ],
          ),
        ),
      ),
    );
  }
}
