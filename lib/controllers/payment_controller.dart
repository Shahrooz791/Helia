import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentController extends GetxController{
  RxList image = [
    'assets/images/hotel_detail/Frame (13).svg',
    'assets/images/hotel_detail/Frame (14).svg',
    'assets/images/hotel_detail/Frame (15).svg',
  ].obs;

  RxList text = [
    'Paypal',
    'Google Pay',
    'Apple Pay',
  ].obs;

  RxInt select = 0.obs;

}