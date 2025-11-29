
import 'package:get/get.dart';

class SecurityController extends GetxController{
  RxList data = [
    'Face ID',
    'Remember me',
    'Touch ID',
  ].obs;

  RxList<bool> values = [false,true,true].obs;

  void getValue(int index){
    values[index] = !values[index];
  }
}