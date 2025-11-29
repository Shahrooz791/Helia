
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class EditProfileController extends GetxController{
  final TextEditingController controller = TextEditingController(text: 'Daniel Austin');
  final TextEditingController controllerTwo = TextEditingController(text: 'Daniel');
  final TextEditingController controllerThree = TextEditingController(text: 'daniel_austin@yourdomain.com');
  final TextEditingController controllerFour = TextEditingController(text: '+1 111 467 378 399');


  RxString date = '12/27/1995'.obs;

  RxString selectedFlag = "".obs;
  RxString selectedCode = "+1".obs;

}