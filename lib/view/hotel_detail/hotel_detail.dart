import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/hotel_detail_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_text.dart';
import 'package:readmore/readmore.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HotelDetail extends StatefulWidget {
  const HotelDetail({super.key});

  @override
  State<HotelDetail> createState() => _HotelDetailState();
}

class _HotelDetailState extends State<HotelDetail> {

  final HotelDetailController hotelDetailController = Get.put(HotelDetailController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      bottomNavigationBar: Container(
        height: 101,
        width: double.infinity,
        decoration: BoxDecoration(
          color: MyColors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.fromBorderSide(BorderSide(color: MyColors.greyFour)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MyText(
              text: '\$29',
              fontWeight: FontWeight.w700,
              fontSize: 27,
              color: MyColors.primary,
            ),
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: MyText(
                text: '/ night',
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: MyColors.darkGreyTwo,
              ),
            ),
            SizedBox(width: 13),
            SizedBox(width: 221, child: Button(text: 'Book Now!',onTapped: (){
              Get.toNamed('/SelectDate');
            },)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Obx(() => SizedBox(
                  width: double.infinity,
                  height: 260,
                  child: PageView.builder(
                    controller: hotelDetailController.pageController,
                    itemCount: hotelDetailController.topImage.length,
                    itemBuilder: (context, index) {
                      return Container(
                        height: 259,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(hotelDetailController.topImage[index]),
                            fit: BoxFit.fill,
                          ),
                        ),
                      );
                    },
                  ),
                ),),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 53,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      BackButton(
                        style: ButtonStyle(
                          iconColor: WidgetStatePropertyAll(MyColors.white),
                        ),
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(
                            'assets/images/hotel_detail/Bookmark.svg',
                            height: 24,
                            width: 23,
                          ),
                          SizedBox(width: 16),
                          SvgPicture.asset(
                            'assets/images/hotel_detail/More Circle.svg',
                            height: 24,
                            width: 23,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 243),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: SmoothPageIndicator(
                      effect: ExpandingDotsEffect(
                        dotHeight: 5,
                        dotWidth: 5,
                        activeDotColor: MyColors.primary,
                        dotColor: MyColors.greyThree,
                      ),
                      controller: hotelDetailController.pageController,
                      count: hotelDetailController.topImage.length,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: MyText(
                      text: 'Royale President Hotel',
                      fontWeight: FontWeight.w700,
                      fontSize: 27,
                      color: MyColors.black,
                    ),
                  ),
                  SizedBox(height: 17),
                  Row(
                    children: [
                      SvgPicture.asset('assets/images/hotel_detail/Group.svg'),
                      SizedBox(width: 6),
                      MyText(
                        text: '79 Place de la Madeleine, Paris, 75009, France ',
                        fontWeight: FontWeight.w700,
                        fontSize: 11,
                        color: MyColors.greySix,
                      ),
                    ],
                  ),
                  SizedBox(height: 27),
                  Divider(color: MyColors.greyFour),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyText(
                        text: 'Gallery Photos',
                        fontWeight: FontWeight.w700,
                        fontSize: 17,
                        color: MyColors.black,
                      ),
                      TextButton(
                        onPressed: () {
                          Get.toNamed('/GalleryPhotos');
                        },
                        child: MyText(
                          text: 'See All',
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: MyColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 13),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  SizedBox(width: 20),
                  Image(
                    image: AssetImage(
                      'assets/images/hotel_detail/Mask Group (1).png',
                    ),
                    height: 86,
                    width: 117,
                  ),
                  SizedBox(width: 10),
                  Image(
                    image: AssetImage(
                      'assets/images/hotel_detail/Mask Group (2).png',
                    ),
                    height: 86,
                    width: 117,
                  ),
                  SizedBox(width: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image(
                      image: AssetImage(
                        'assets/images/hotel_detail/Mask Group (3).jpg',
                      ),
                      height: 86,
                      width: 117,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 26),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: MyText(
                      text: 'Details',
                      fontWeight: FontWeight.w700,
                      fontSize: 17,
                      color: MyColors.black,
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      details('assets/images/hotel_detail/Frame.svg', 'Hotels'),
                      details(
                        'assets/images/hotel_detail/Frame (1).svg',
                        '4 Bedrooms',
                      ),
                      details(
                        'assets/images/hotel_detail/Frame (2).svg',
                        '2 Bathrooms',
                      ),
                      details(
                        'assets/images/hotel_detail/Frame (3).svg',
                        '4000 sqft',
                      ),
                    ],
                  ),
                  SizedBox(height: 27),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: MyText(
                      text: 'Description',
                      fontWeight: FontWeight.w700,
                      fontSize: 17,
                      color: MyColors.black,
                    ),
                  ),
                  SizedBox(height: 13),
                  ReadMoreText(
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in cillum pariatur.Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. ',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 11,
                      color: MyColors.black,
                    ),
                    trimLines: 6,
                    colorClickableText: MyColors.primary,
                    moreStyle: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 11,
                      color: MyColors.primary,
                    ),
                  ),
                  SizedBox(height: 27),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: MyText(
                      text: 'Facilites',
                      fontWeight: FontWeight.w700,
                      fontSize: 17,
                      color: MyColors.black,
                    ),
                  ),
                  SizedBox(height: 17),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      details('assets/images/hotel_detail/Frame (4).svg', 'Swimming Pool'),
                      details(
                        'assets/images/hotel_detail/Frame (5).svg',
                        'WiFi',
                      ),
                      details(
                        'assets/images/hotel_detail/Frame (6).svg',
                        'Restaurant',
                      ),
                      details(
                        'assets/images/hotel_detail/Frame (7).svg',
                        'Parking',
                      ),
                    ],
                  ),
                  SizedBox(height: 17),
                  Row(
                    children: [
                      details('assets/images/hotel_detail/Frame (8).svg', 'Meeting Room'),
                      Spacer(flex: 4,),
                      details(
                        'assets/images/hotel_detail/Frame (9).svg',
                        'Elevator',
                      ),
                      Spacer(flex: 4,),
                      details(
                        'assets/images/hotel_detail/Frame (10).svg',
                        'Fitness Center',
                      ),
                      Spacer(flex: 1,),
                      details(
                        'assets/images/hotel_detail/Frame (11).svg',
                        '24-hours Open',
                      ),
                    ],
                  ),
                  SizedBox(height: 27),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: MyText(
                      text: 'Location',
                      fontWeight: FontWeight.w700,
                      fontSize: 17,
                      color: MyColors.black,
                    ),
                  ),
                  SizedBox(height: 13),
                  InkWell(
                    onTap: (){
                      Get.toNamed('/Location');
                    },
                    child: Stack(
                      children: [
                        ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(15),
                            child: Image(image: AssetImage('assets/images/hotel_detail/Image.png'))),
                        Padding(
                          padding: const EdgeInsets.only(top: 60),
                          child: Center(child: SvgPicture.asset('assets/images/hotel_detail/Location.svg',height: 34,width: 33,)),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 27),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          MyText(
                            text: 'Review',
                            fontWeight: FontWeight.w700,
                            fontSize: 17,
                            color: MyColors.black,
                          ),
                          SizedBox(width: 10,),
                          SvgPicture.asset(
                            'assets/images/home/Star.svg',
                            height: 11,
                            width: 10,
                          ),
                          SizedBox(width: 3),
                          MyText(
                            text: '4.8',
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                            color: MyColors.primary,
                          ),
                          SizedBox(width: 8),
                          MyText(
                            text: '(4,981 reviews)',
                            fontWeight: FontWeight.w600,
                            fontSize: 10,
                            color: MyColors.greyFive,
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: () {
                          Get.toNamed('/Reviews');
                        },
                        child: MyText(
                          text: 'See All',
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: MyColors.primary,
                        ),
                      ),
                    ],
                  ),
                  reviews('assets/images/hotel_detail/girlOne.png', 'Jenny Wilson', 'Dec 10, 2024', '5', 'Very nice and comfortable hotel, thank you for accompanying my vacation!'),
                  SizedBox(height: 17,),
                  reviews('assets/images/hotel_detail/boyOne.png', 'Guy Hawkins', 'Dec 10, 2024', '4', 'Very beautiful hotel, my family and I are very satisfied with the service!'),
                  SizedBox(height: 17,),
                  reviews('assets/images/hotel_detail/girlTwo.png', 'Kristin Watson', 'Dec 09, 2024', '5', "The rooms are very comfortable and the natural views are amazing, can't wait to come back again!"),
                  SizedBox(height: 17,),
                  Container(
                    height: 47,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: MyColors.lightGreen,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MyText(
                          text: 'More',
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: MyColors.primary,
                        ),
                        SizedBox(width: 13,),
                        SvgPicture.asset('assets/images/hotel_detail/Arrow - Down 2.svg',height: 16,width: 16,),
                      ],
                    ),
                  ),
                  SizedBox(height: 22,),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget details(String image, String text) {
    return Column(
      children: [
        SvgPicture.asset(image, height: 27, width: 26),
        SizedBox(height: 6),
        MyText(
          text: text,
          fontWeight: FontWeight.w500,
          fontSize: 10,
          color: MyColors.black,
        ),
      ],
    );
  }
  Widget reviews(String image,String name,String date,String review,String text){
    return  Card(
      elevation: 0.2,
      color: MyColors.white,
      margin: EdgeInsets.zero,
      child: Container(
        height: 127,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image(image: AssetImage(image),height: 41,width: 40,),
                      SizedBox(width: 13,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyText(text: name, fontWeight: FontWeight.w700, fontSize: 13, color: MyColors.black),
                          MyText(text: date, fontWeight: FontWeight.w500, fontSize: 10, color: MyColors.darkGreyTwo),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    height: 27,
                    width: 50,
                    decoration: BoxDecoration(
                      color: MyColors.primary,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset('assets/images/search/Star (white).svg',height: 10,width: 10,),
                        SizedBox(width: 6),
                        MyText(
                          text: review,
                          fontWeight: FontWeight.w600,
                          fontSize: 11,
                          color: MyColors.white,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10,),
              MyText(
                text: text,
                fontWeight: FontWeight.w400,
                fontSize: 11,
                color: MyColors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
