
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../ui_helper/custom_colors.dart';

class SearchPageController extends GetxController{
  RxInt selectionButton = 0.obs;
  RxBool icon = true.obs;
  RxInt country = 0.obs;
  RxInt result = 0.obs;
  RxInt star = 0.obs;
  Rx<Color> searchIconColor = Color(0xffBDBDBD).obs;
  Rx<Color> bgColor = MyColors.grey.obs;
  Rx<BorderSide> borderSide = BorderSide.none.obs;
  RxBool recent = false.obs;

  RxList<String> recents = [
    'Palazzo Hotel',
    'Bulgari Hotel',
    'Amsterdam, Netherlands',
    'Martinez Cannes Hotel',
    'London, United Kingdom',
    'Palms Casino Hotel',
  ].obs;

  RxList<bool> recentsValue= [true,true,true,true,true,true].obs;

  void recentClosed(int index){
    recentsValue[index] = !recentsValue[index];
  }

  RxList facilities = [
    'WiFi',
    'Swimming Pool',
    'Parking',
    'Restaurant',
  ].obs;

  RxList<bool> facilitiesTemp = [true,true,false,false].obs;

  void check(int index, bool? value){
    if (value != null) {
      facilitiesTemp[index] = value;
    }
  }

  RxList accommodation = [
    'Hotels',
    'Resorts',
    'Villas',
    'Apartments',
  ].obs;

  RxList<bool> accommodationTemp = [true,false,true,false].obs;

  void accommodationCheck(int index,bool? value){
    if(value != null){
      accommodationTemp[index] = value;
    }
  }

  Rx<RangeValues> values = RangeValues(18, 50).obs;

  Rx<RangeLabels> labels = RangeLabels( '\$18' , '\$50').obs;

  void updateRange(RangeValues newValue){
    values.value = newValue;
    labels.value = RangeLabels(
      "\$${newValue.start.toInt()}",
      "\$${newValue.end.toInt()}",
    );
  }
}