
import 'package:get/get.dart';

class SettingNotificationController extends GetxController{
  RxList notData = [
    'General Notification',
    'Sound',
    'Vibrate',
    'App Updates',
    'New Service Available',
    'New tips available',
  ].obs;

  RxList<bool> check = [true,false,false,true,false,false].obs;

  void getValue(int index){
    check[index] = !check[index];
  }

}