
import 'package:get/get.dart';

class PaymentChoosedController extends GetxController{

  RxList image = [
    'assets/images/hotel_detail/Frame (13).svg',
    'assets/images/hotel_detail/Frame (14).svg',
    'assets/images/hotel_detail/Frame (15).svg',
    'assets/images/hotel_detail/Image (2).png',
  ].obs;

  RxList text = [
    'Paypal',
    'Google Pay',
    'Apple Pay',
    '•••• •••• •••• •••• 4679',
  ].obs;

  RxInt select = 3.obs;

}