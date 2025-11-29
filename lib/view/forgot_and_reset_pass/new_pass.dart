import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/new_pass_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_textfield.dart';

import '../../ui_helper/custom_back_arrow_button.dart';
import '../../ui_helper/custom_text.dart';

class NewPass extends StatefulWidget {
  const NewPass({super.key});

  @override
  State<NewPass> createState() => _NewPassState();
}

class _NewPassState extends State<NewPass> {
  final NewPassController newPassController = Get.put(NewPassController());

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
                    text: 'Create New Password',
                    fontWeight: FontWeight.w400,
                    fontSize: 22,
                    color: MyColors.black,
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 260,
                    width: 260,
                    child: Image(
                      image: AssetImage(
                        'assets/images/forgot_pass/Group (1).png',
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Align(
                alignment: Alignment.centerLeft,
                child: MyText(
                  text: 'Create Your New Password',
                  fontWeight: FontWeight.w400,
                  fontSize: 15,
                  color: MyColors.black,
                ),
              ),
              SizedBox(height: 20),
              Obx(() => InputField(
                controller: newPassController.controller.value,
                obscureText: newPassController.hide.value,
                enable: false,
                hintText: 'Enter New Password',
                prefixIcon: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 20,
                      width: 20,
                      child: SvgPicture.asset(
                        'assets/images/forgot_pass/Lock.svg',
                      ),
                    ),
                  ],
                ),
                suffixIcon: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 20,
                      width: 20,
                      child: InkWell(
                        onTap: () {
                          newPassController.hide.value =
                          !newPassController.hide.value;
                        },
                        child: newPassController.hide == true
                            ? SvgPicture.asset(
                          'assets/images/forgot_pass/Hide.svg',
                        )
                            : Icon(
                          Icons.remove_red_eye,
                          color: MyColors.black,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),),
              SizedBox(height: 20),
              Obx(() => InputField(
                controller: newPassController.controllerTwo.value,
                obscureText: newPassController.hideTwo.value,
                enable: false,
                hintText: 'Enter New Password',
                prefixIcon: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 20,
                      width: 20,
                      child: SvgPicture.asset(
                        'assets/images/forgot_pass/Lock.svg',
                      ),
                    ),
                  ],
                ),
                suffixIcon: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 20,
                      width: 20,
                      child: InkWell(
                        onTap: () {
                          newPassController.hideTwo.value =
                          !newPassController.hideTwo.value;
                        },
                        child: newPassController.hideTwo == true
                            ? SvgPicture.asset(
                          'assets/images/forgot_pass/Hide.svg',
                        )
                            : Icon(
                          Icons.remove_red_eye,
                          color: MyColors.black,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),),
              SizedBox(height: 20),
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
                      value: newPassController.check.value,
                      onChanged: (value) {
                        newPassController.check.value = value!;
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
              SizedBox(height: 45),
              Button(
                text: 'Continue',
                onTapped: () {
                  if(newPassController.controller.value.text.toString() != newPassController.controllerTwo.value.text.toString()){
                    Get.snackbar('', 'Please enter same Password');
                  }else{
                    if (newPassController.check == false ) {
                      Get.snackbar('', 'Remember Me');
                    } else {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return Dialog(
                            child: Container(
                              height: 410,
                              width: 370,
                              decoration: BoxDecoration(
                                color: MyColors.white,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(32),
                                child: Column(
                                  children: [
                                    SvgPicture.asset(
                                      'assets/images/forgot_pass/Group (2).svg',
                                    ),
                                    SizedBox(height: 20),
                                    MyText(
                                      text: 'Congratulations!',
                                      fontWeight: FontWeight.w700,
                                      fontSize: 24,
                                      color: MyColors.primary,
                                    ),
                                    SizedBox(height: 15),
                                    MyText(
                                      text: 'Your account is ready to use',
                                      fontWeight: FontWeight.w400,
                                      fontSize: 15,
                                      color: MyColors.black,
                                    ),
                                    SizedBox(height: 20),
                                    Button(text: 'Go to Homepage',onTapped: (){
                                      Get.toNamed('/BottomNavigators');
                                    },),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
