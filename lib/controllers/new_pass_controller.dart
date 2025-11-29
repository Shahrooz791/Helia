
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class NewPassController  extends GetxController{
  RxBool check = false.obs;
  RxBool hide = true.obs;
  RxBool hideTwo = true.obs;
  Rx<TextEditingController> controller = TextEditingController().obs;
  Rx<TextEditingController> controllerTwo = TextEditingController().obs;
}