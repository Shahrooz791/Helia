
import 'package:get/get.dart';

class HotelBookingController extends GetxController{
  RxInt select = 0.obs;

  RxList text = [
    'Ongoing',
    'Completed',
    'Canceled',
  ].obs;

  RxList ongoingData = [
    ['assets/images/my_hotel/Mask Group.png','Royale President Hotel','Paris, France'],
    ['assets/images/my_hotel/Mask Group (1).png','Monte-Carlo Hotel','Rome, Italia'],
    ['assets/images/my_hotel/Mask Group (2).png','Lagonissi Royal Villa','London, United Kingdom'],
  ].obs;

  RxList completed = [
    ['assets/images/my_hotel/Mask Group (3).png','Bulgari Resort','Paris, France'],
    ['assets/images/my_hotel/Mask Group (4).png','Hotel Martinez Cannes','Amsterdam, Netherlands'],
    ['assets/images/my_hotel/Mask Group (5).png','Faena Miami Beach','Rome, Italia'],
  ].obs;

  RxList canceled = [
    ['assets/images/my_hotel/Mask Group (6).png','Palms Casino Resort','London, United Kingdom'],
    ['assets/images/my_hotel/Mask Group (7).png','The Mark Hotel','Luxemburg, Germany'],
    ['assets/images/my_hotel/Mask Group (8).png','Palazzo Versace Dubai','Dubai, United Arab Emirates'],
  ].obs;
}