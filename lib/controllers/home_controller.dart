
import 'package:get/get.dart';

class HomeController extends GetxController{
  RxInt selectionButton = 0.obs;

  RxList recentBook = [
    [
      'President Hotel',
      'Paris, France',
      '4.8',
      '(4,378 reviews)',
      '\$35',
      'assets/images/home/Mask Group (1).png',
    ],
    [
      'Palms Casino',
      'Amsterdam, Netherlands',
      '4.9',
      '(5,283 reviews)',
      '\$29',
      'assets/images/home/Rectangle.png',
    ],
    [
      'Palazzo Versace',
      'Rome, Italia',
      '4.7',
      '(3,277 reviews)',
      '\$36',
      'assets/images/home/Rectangle (1).png',
    ],
    [
      'Bulgari Resort',
      'Istanbul, Turkiye',
      '4.8',
      '(4,981 reviews)',
      '\$27',
      'assets/images/home/Mask Group (3).png',
    ],
    [
      'Martinez Cannes',
      'London, United Kingdom',
      '4.6',
      '(3,672 reviews)',
      '\$32',
      'assets/images/home/Mask Group (4).png',
    ],
  ].obs;

  RxList temp = [].obs;

  add(String value){
    temp.add(value);
  }

  remove(String value){
    temp.remove(value);
  }

}