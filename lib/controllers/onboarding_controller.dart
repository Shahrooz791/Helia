
import 'package:get/get.dart';

class OnboardingController extends GetxController{
  RxInt textIndex = 0.obs;

  get(int value){
    textIndex.value = value;
  }


}