import 'dart:math';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../ui_helper/custom_colors.dart';

class BlankFormController extends GetxController {
  RxString image = ''.obs;
  RxString date = 'Date of Birth'.obs;
  Rx<TextEditingController> controller = TextEditingController().obs;
  Rx<TextEditingController> controllerTwo = TextEditingController().obs;
  Rx<TextEditingController> controllerThree = TextEditingController().obs;
  Rx<TextEditingController> controllerFour = TextEditingController().obs;
  Rx<TextEditingController> controllerFive = TextEditingController().obs;

  final Rx<TextStyle> genderTextStyle = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 14,
    color: MyColors.darkGrey,
  ).obs;

  Future getImage() async {
    final ImagePicker imagePicker = ImagePicker();

    final picker = await imagePicker.pickImage(source: ImageSource.gallery);
    if (picker != null) {
      image.value = picker.path.toString();
    }
  }
}
