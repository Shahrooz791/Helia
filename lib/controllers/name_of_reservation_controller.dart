import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class NameOfReservationController extends GetxController{

  RxInt select = 0.obs;

  RxList about = [
    'Mr.',
    'Mrs.',
    'Ms.',
  ].obs;

  RxString date = 'Date of Birth'.obs;

  RxString selectedFlag = "".obs;
  RxString selectedCode = "+1".obs;

  final TextEditingController controllerOne = TextEditingController();
  final TextEditingController controllerTwo = TextEditingController();
  final TextEditingController controllerThree = TextEditingController();
  final TextEditingController controllerFour = TextEditingController();

}