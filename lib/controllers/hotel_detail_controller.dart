
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class HotelDetailController extends GetxController{
  RxList<String> topImage = [
    'assets/images/hotel_detail/Rectangle.png',
    'assets/images/hotel_detail/Rectangle.png',
    'assets/images/hotel_detail/Rectangle.png',
    'assets/images/hotel_detail/Rectangle.png',
    'assets/images/hotel_detail/Rectangle.png',
  ].obs;

  final PageController pageController = PageController();
}