

import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../ui_helper/custom_colors.dart';

class SignInController extends GetxController{
  RxBool bl = false.obs;
  RxBool bls = false.obs;
  RxBool check = false.obs;
  RxString emailIcon = 'assets/images/sign_in/Message.svg'.obs;
  RxString lockIcon = 'assets/images/sign_in/Lock.svg'.obs;
  RxString removeIcon = 'assets/images/sign_in/Hide.svg'.obs;
  Rx<Color> removeIconColor = MyColors.darkGrey.obs;
  Rx<BorderSide> borderSide = BorderSide.none.obs;
  Rx<Color> bg = MyColors.grey.obs;
  RxDouble width = 20.0.obs;
  RxDouble height = 20.0.obs;
  Rx<TextEditingController> controller = TextEditingController().obs;
  Rx<TextEditingController> controllerTwo = TextEditingController().obs;
}