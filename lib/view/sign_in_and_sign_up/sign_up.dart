import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/sign_up_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_textfield.dart';
import '../../ui_helper/custom_back_arrow_button.dart';
import '../../ui_helper/custom_text.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final SignUpController signUpController = Get.put(SignUpController());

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
              signUpController.bl.value = true;
            },
            child: Column(
              children: [
                SizedBox(height: 68),
                Align(alignment: Alignment.topLeft, child: BackArrowButton()),
                SizedBox(height: 35),
                Align(
                  alignment: Alignment.topLeft,
                  child: MyText(
                    text: 'Create your\nAccount',
                    fontWeight: FontWeight.w700,
                    fontSize: 40,
                    color: MyColors.black,
                  ),
                ),
                SizedBox(height: 40),
                Obx(() {
                  return InputField(
                    controller: signUpController.controller.value,
                    onChanged: (Str) {
                      signUpController.emailIcon.value =
                          'assets/images/sign_in/Group.svg';
                      signUpController.width.value = 15;
                      signUpController.height.value = 15;
                    },
                    hintText: 'Email',
                    enable: signUpController.bl.value,
                    onTapped: () {
                      setState(() {
                        signUpController.bl.value = !signUpController.bl.value;
                      });
                    },
                    prefixIcon: Obx(
                      () => Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            signUpController.emailIcon.value,
                            width: signUpController.width.value,
                            height: signUpController.height.value,
                            fit: BoxFit.fill,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                SizedBox(height: 15),
                Obx(() {
                  return Focus(
                    onFocusChange: (hasFocus){

                    },
                    child: InputField(
                      controller: signUpController.controllerTwo.value,
                      bgColors: signUpController.bg.value,
                      borderSide: signUpController.borderSide.value,
                      onEditingComplete: () {
                        signUpController.bg.value = MyColors.grey;
                        signUpController.borderSide.value = BorderSide.none;
                        signUpController.lockIcon.value =
                            'assets/images/sign_in/Group (1).svg';
                        signUpController.removeIcon.value =
                            'assets/images/sign_in/Hide (2).svg';
                        signUpController.removeIconColor.value = MyColors.black;
                        signUpController.width.value = 15;
                        signUpController.height.value = 15;
                        FocusScope.of(context).unfocus();
                      },
                      onChanged: (s) {
                        signUpController.bg.value = Color(0xffEDF9F2);
                        signUpController.borderSide.value = BorderSide(
                          color: MyColors.primary,
                        );
                        signUpController.removeIcon.value =
                            'assets/images/sign_in/Hide (1).svg';
                        signUpController.lockIcon.value =
                            'assets/images/sign_in/Group (2).svg';
                        signUpController.removeIconColor.value = MyColors.primary;
                        signUpController.width.value = 15;
                        signUpController.height.value = 15;
                      },
                      hintText: 'Password',
                      enable: signUpController.bl.value,
                      onTapped: () {
                        setState(() {
                          signUpController.bl.value = !signUpController.bl.value;
                        });
                      },
                      prefixIcon: Obx(
                        () => Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              signUpController.lockIcon.value,
                              width: 20,
                              height: 20,
                              fit: BoxFit.fill,
                            ),
                          ],
                        ),
                      ),
                      obscureText: signUpController.bls.value,
                      suffixIcon: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          InkWell(
                            onTap: () {
                              signUpController.bls.value =
                                  !signUpController.bls.value;
                            },
                            child: signUpController.bls == true
                                ?
                                SvgPicture.asset(
                                    signUpController.removeIcon.value,
                                    width: 20,
                                    height: 20,
                                    fit: BoxFit.fill,
                                  ) : Icon(
                              Icons.remove_red_eye,
                              color: signUpController.removeIconColor.value,
                              size: 19,
                            ),
                          ),
                        ],
                      ),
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
                        value: signUpController.check.value,
                        onChanged: (value) {
                          signUpController.check.value = value!;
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
                    text: 'Sign up',
                    bg: signUpController.check == true && signUpController.controller.value.text.isNotEmpty && signUpController.controllerTwo.value.text.isNotEmpty
                        ? MyColors.primary
                        : MyColors.darkGreen,
                    onTapped: (){
                      if(signUpController.check == true && signUpController.controller.value.text.isNotEmpty && signUpController.controllerTwo.value.text.isNotEmpty){
                        Get.toNamed('/BlankForm');
                      }else{
                        Get.snackbar('', 'Please enter Email and Password');
                      }
                    },
                  ),
                ),
                SizedBox(height: 40),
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
                     Get.toNamed('/SignIn');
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
                              text: 'Already have an account? ',
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                fontFamily: 'Urbanist',
                                color: MyColors.darkGrey,
                              ),
                            ),
                            TextSpan(
                              text: 'Sign in',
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
