
import 'package:get/get.dart';

class ReviewsController extends GetxController{
  RxInt star = 0.obs;
  RxInt rate = 3.obs;

  RxList<String> review = [
    'All',
    '5',
    '4',
    '3',
    '2',
    '1',
  ].obs;

  RxList reviewDetails = [
    ['assets/images/hotel_detail/girlOne.png','Jenny Wilson','Dec 10, 2024','5','Very nice and comfortable hotel, thank you for accompanying my vacation!'],
    ['assets/images/hotel_detail/boyOne.png', 'Guy Hawkins', 'Dec 10, 2024', '4', 'Very beautiful hotel, my family and I are very satisfied with the service!'],
    ['assets/images/hotel_detail/girlTwo.png', 'Kristin Watson', 'Dec 09, 2024', '5', "The rooms are very comfortable and the natural views are amazing, can't wait to come back again!"],
    ['assets/images/hotel_detail/boyTwo.png', 'Darrell Steward', 'Dec 09, 2024', '5', "Extraordinary! I am very happy with the facilities and services provided! Highly recommended!"],
  ].obs;
}