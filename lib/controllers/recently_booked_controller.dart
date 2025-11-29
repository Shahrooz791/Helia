

import 'package:get/get.dart';

class RecentlyBookedController extends GetxController{

  RxBool icon = true.obs;


  RxList booked = [
    ['assets/images/home/Mask Group (5).png','President Mila  De Hotel','4.8','Paris, France','\$35'],
    ['assets/images/home/Mask Group (6).png','Palazzo Versace Pico Hotel','4.7','Rome, Italia','\$36'],
    ['assets/images/home/Mask Group (7).png','Faena Hotel Miami Beach','4.9','London, UK','\$38'],
    ['assets/images/home/Mask Group (8).png','De Paris Monte-Carlo Hotel','4.6','Istanbul, Turkey','\$29'],
    ['assets/images/home/Rectangle (2).png','Grand Resort Lagonissi','4.3','Pakistan, Lahore','\$51'],
    ['assets/images/home/Rectangle (3).png','Martinez Cannes Hotel','4.1','India, Jalandhar','\$25'],
  ].obs;

  RxList temp = [].obs;

  add(String value){
    temp.add(value);
  }

  remove(String value){
    temp.remove(value);
  }

}
