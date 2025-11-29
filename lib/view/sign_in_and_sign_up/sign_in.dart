import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_textfield.dart';
import '../../controllers/sign_in_controller.dart';
import '../../ui_helper/custom_back_arrow_button.dart';
import '../../ui_helper/custom_text.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {

  final SignInController signInController = Get.put(SignInController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: InkWell(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            hoverColor: Colors.transparent,
            focusColor: Colors.transparent,
            onTap: () {
              signInController.bl.value = true;
            },
            child: Column(
              children: [
                SizedBox(height: 68),
                Align(alignment: Alignment.topLeft, child: BackArrowButton()),
                SizedBox(height: 20),
                Align(
                  alignment: Alignment.topLeft,
                  child: MyText(
                    text: 'Login to your\nAccount',
                    fontWeight: FontWeight.w700,
                    fontSize: 40,
                    color: MyColors.black,
                  ),
                ),
                SizedBox(height: 30),
                Obx(() {
                  return InputField(
                    controller: signInController.controller.value,
                    onChanged: (Str) {
                      signInController.emailIcon.value =
                      'assets/images/sign_in/Group.svg';
                      signInController.width.value = 15;
                      signInController.height.value = 15;
                    },
                    hintText: 'Email',
                    enable: signInController.bl.value,
                    onTapped: () {
                      setState(() {
                        signInController.bl.value = !signInController.bl.value;
                      });
                    },
                    prefixIcon: Obx(
                          () => Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            signInController.emailIcon.value,
                            width: signInController.width.value,
                            height: signInController.height.value,
                            fit: BoxFit.fill,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                SizedBox(height: 15),
                Obx(() {
                  return InputField(
                    controller: signInController.controllerTwo.value,
                    bgColors: signInController.bg.value,
                    borderSide: signInController.borderSide.value,
                    onEditingComplete: () {
                      signInController.bg.value = MyColors.grey;
                      signInController.borderSide.value = BorderSide.none;
                      signInController.lockIcon.value =
                      'assets/images/sign_in/Group (1).svg';
                      signInController.removeIcon.value =
                      'assets/images/sign_in/Hide (2).svg';
                      signInController.removeIconColor.value = MyColors.black;
                      signInController.width.value = 15;
                      signInController.height.value = 15;
                      FocusScope.of(context).unfocus();
                    },
                    onChanged: (s) {
                      signInController.bg.value = Color(0xffEDF9F2);
                      signInController.borderSide.value = BorderSide(
                        color: MyColors.primary,
                      );
                      signInController.removeIcon.value =
                      'assets/images/sign_in/Hide (1).svg';
                      signInController.lockIcon.value =
                      'assets/images/sign_in/Group (2).svg';
                      signInController.removeIconColor.value = MyColors.primary;
                      signInController.width.value = 15;
                      signInController.height.value = 15;
                    },
                    hintText: 'Password',
                    enable: signInController.bl.value,
                    onTapped: () {
                      setState(() {
                        signInController.bl.value = !signInController.bl.value;
                      });
                    },
                    prefixIcon: Obx(
                          () => Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            signInController.lockIcon.value,
                            width: 20,
                            height: 20,
                            fit: BoxFit.fill,
                          ),
                        ],
                      ),
                    ),
                    obscureText: signInController.bls.value,
                    suffixIcon: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {
                            signInController.bls.value =
                            !signInController.bls.value;
                          },
                          child: signInController.bls == true
                              ?
                              SvgPicture.asset(
                            signInController.removeIcon.value,
                            width: 20,
                            height: 20,
                            fit: BoxFit.fill,
                          ) : Icon(
                            Icons.remove_red_eye,
                            color: signInController.removeIconColor.value,
                            size: 19,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Obx(
                          () => Checkbox(
                        visualDensity: VisualDensity.compact,
                        checkColor: MyColors.white,
                        focusColor: MyColors.primary,
                        hoverColor: Colors.yellow,
                        activeColor: MyColors.primary,
                        shape: RoundedRectangleBorder(
                          side: BorderSide(color: MyColors.primary, width: 3),
                          borderRadius: BorderRadiusGeometry.circular(7),
                        ),
                        side: BorderSide(color: MyColors.primary, width: 2),
                        value: signInController.check.value,
                        onChanged: (value) {
                          signInController.check.value = value!;
                        },
                      ),
                    ),
                    MyText(
                      text: 'Remember me',
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: MyColors.black,
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Obx(
                      () => Button(
                    text: 'Sign in',
                    bg: signInController.check == true && signInController.controller.value.text.isNotEmpty && signInController.controllerTwo.value.text.isNotEmpty
                        ? MyColors.primary
                        : MyColors.darkGreen,onTapped: (){
                      if(signInController.check == true && signInController.controller.value.text.isNotEmpty && signInController.controllerTwo.value.text.isNotEmpty){
                        Get.toNamed('/BlankForm');
                      }else{
                        Get.snackbar('', 'Please enter Email and Password');
                      }
                      },
                  ),
                ),
                SizedBox(height: 10),
                TextButton(onPressed: (){
                  Get.toNamed('/ForgotPass');
                }, child: MyText(text: 'Forgot the password?', fontWeight: FontWeight.w600, fontSize: 15, color: MyColors.primary),),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 80,
                      child: Divider(color: MyColors.greyFour),
                    ),
                    SizedBox(width: 10),
                    MyText(
                      text: 'or continue with',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: MyColors.darkGreyTwo,
                    ),
                    SizedBox(width: 10),
                    SizedBox(
                      width: 80,
                      child: Divider(color: MyColors.greyFour),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    layout('assets/images/sign_in/Frame.svg'),
                    layout('assets/images/sign_in/Frame (1).svg'),
                    layout('assets/images/sign_in/Frame (2).svg'),
                  ],
                ),
                SizedBox(height: 50),
                InkWell(
                  onTap: () {
                    Get.toNamed('/SignUp');
                  },
                  borderRadius: BorderRadius.circular(5),
                  child: SizedBox(
                    height: 30,
                    width: 230,
                    child: Center(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Don’t have an account? ',
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                fontFamily: 'Urbanist',
                                color: MyColors.darkGrey,
                              ),
                            ),
                            TextSpan(
                              text: 'Sign up',
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                fontFamily: 'Urbanist',
                                color: MyColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget layout(String image) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 60,
        width: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.fromBorderSide(BorderSide(color: MyColors.greyFour)),
        ),
        child: Center(child: SvgPicture.asset(image)),
      ),
    );
  }
}
