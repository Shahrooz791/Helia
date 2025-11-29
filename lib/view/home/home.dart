import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/home_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_text.dart';
import 'package:helia/ui_helper/custom_textfield.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  final HomeController homeController = Get.put(HomeController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 68),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        'assets/images/home/Type=Logo Default, Component=Logo.svg',
                      ),
                      SizedBox(width: 15),
                      MyText(
                        text: 'Helia',
                        fontWeight: FontWeight.w700,
                        fontSize: 22,
                        color: MyColors.black,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      InkWell(
                          onTap: (){
                            Get.toNamed('/Notifications');
                          },
                          child: SvgPicture.asset('assets/images/home/Notification.svg')),
                      SizedBox(width: 15),
                      SvgPicture.asset('assets/images/home/Bookmark.svg'),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Align(
                alignment: Alignment.centerLeft,
                child: MyText(
                  text: 'Hello, Daniel 👋',
                  fontWeight: FontWeight.w700,
                  fontSize: 30,
                  color: MyColors.black,
                ),
              ),
            ),
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: InputField(
                enable: false,
                hintText: 'Search',
                prefixIcon: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [SvgPicture.asset('assets/images/home/Search.svg')],
                ),
                suffixIcon: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [SvgPicture.asset('assets/images/home/Filter.svg')],
                ),
              ),
            ),
            SizedBox(height: 15),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(width: 24),
                  Obx(() {
                    return Button(
                      text: 'Recommended',
                      onTapped: () {
                        homeController.selectionButton.value = 0;
                      },
                      height: 38,
                      width: 130,
                      bg: homeController.selectionButton == 0
                          ? MyColors.primary
                          : MyColors.white,
                      borderSide: homeController.selectionButton == 0
                          ? BorderSide.none
                          : BorderSide(color: MyColors.primary, width: 2),
                      textStyle: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        fontFamily: 'Urbanist',
                        color: homeController.selectionButton == 0
                            ? MyColors.white
                            : MyColors.primary,
                      ),
                    );
                  }),
                  SizedBox(width: 5),
                  Obx(() {
                    return Button(
                      text: 'Popular',
                      onTapped: () {
                        homeController.selectionButton.value = 1;
                      },
                      height: 38,
                      width: 90,
                      bg: homeController.selectionButton == 1
                          ? MyColors.primary
                          : MyColors.white,
                      borderSide: homeController.selectionButton == 01
                          ? BorderSide.none
                          : BorderSide(color: MyColors.primary, width: 2),
                      textStyle: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        fontFamily: 'Urbanist',
                        color: homeController.selectionButton == 1
                            ? MyColors.white
                            : MyColors.primary,
                      ),
                    );
                  }),
                  SizedBox(width: 5),
                  Obx(() {
                    return Button(
                      text: 'Trending',
                      onTapped: () {
                        homeController.selectionButton.value = 2;
                      },
                      height: 38,
                      width: 90,
                      bg: homeController.selectionButton == 2
                          ? MyColors.primary
                          : MyColors.white,
                      borderSide: homeController.selectionButton == 2
                          ? BorderSide.none
                          : BorderSide(color: MyColors.primary, width: 2),
                      textStyle: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        fontFamily: 'Urbanist',
                        color: homeController.selectionButton == 2
                            ? MyColors.white
                            : MyColors.primary,
                      ),
                    );
                  }),
                  SizedBox(width: 5),
                  Obx(() {
                    return Button(
                      text: 'Normals',
                      onTapped: () {
                        homeController.selectionButton.value = 3;
                      },
                      height: 38,
                      width: 90,
                      bg: homeController.selectionButton == 3
                          ? MyColors.primary
                          : MyColors.white,
                      borderSide: homeController.selectionButton == 3
                          ? BorderSide.none
                          : BorderSide(color: MyColors.primary, width: 2),
                      textStyle: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        fontFamily: 'Urbanist',
                        color: homeController.selectionButton == 3
                            ? MyColors.white
                            : MyColors.primary,
                      ),
                    );
                  }),
                  SizedBox(width: 24),
                ],
              ),
            ),
            SizedBox(height: 15),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [room(), room()]),
            ),
            SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyText(
                    text: 'Recently Booked',
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                    color: MyColors.black,
                  ),
                  TextButton(
                    onPressed: () {
                      Get.toNamed('/RecentlyBooked');
                    },
                    child: MyText(
                      text: 'See All',
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: MyColors.primary,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 800,
              child: ListView.builder(
                padding: EdgeInsets.zero,
                primary: false,
                itemCount: homeController.recentBook.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24,vertical: 5),
                    child: Card(
                      color: MyColors.white,
                      elevation: 0.2,
                      child: InkWell(
                        onTap: (){
                          Get.toNamed('/HotelDetail');
                        },
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          height: 125,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    SizedBox(
                                      height: 90,
                                      width: 90,
                                      child: Image(
                                        image: AssetImage(homeController.recentBook[index][5]),
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        MyText(
                                          text: homeController.recentBook[index][0],
                                          fontWeight: FontWeight.w700,
                                          fontSize: 18,
                                          color: MyColors.black,
                                        ),
                                        SizedBox(height: 10),
                                        MyText(
                                          text: homeController.recentBook[index][1],
                                          fontWeight: FontWeight.w400,
                                          fontSize: 13,
                                          color: MyColors.darkGreyTwo,
                                        ),
                                        SizedBox(height: 10),
                                        Row(
                                          children: [
                                            SvgPicture.asset(
                                              'assets/images/home/Star.svg',
                                            ),
                                            SizedBox(width: 3),
                                            MyText(
                                              text: homeController.recentBook[index][2],
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                              color: MyColors.primary,
                                            ),
                                            SizedBox(width: 8),
                                            MyText(
                                              text: homeController.recentBook[index][3],
                                              fontWeight: FontWeight.w600,
                                              fontSize: 12,
                                              color: MyColors.greyFive,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    MyText(
                                      text: homeController.recentBook[index][4],
                                      fontWeight: FontWeight.w700,
                                      fontSize: 20,
                                      color: MyColors.primary,
                                    ),
                                    SizedBox(height: 4),
                                    MyText(
                                      text: '/ night',
                                      fontWeight: FontWeight.w400,
                                      fontSize: 10,
                                      color: MyColors.darkGreyTwo,
                                    ),
                                    SizedBox(height: 19),
                                    Obx(() {
                                      return  InkWell(
                                        onTap: () {
                                          if(homeController.temp.contains(homeController.recentBook[index].toString())){
                                            homeController.remove(homeController.recentBook[index].toString());
                                          }else{
                                            homeController.add(homeController.recentBook[index].toString());
                                          }
                                        },
                                        child: homeController.temp.contains(homeController.recentBook[index].toString())
                                            ? SvgPicture.asset(
                                          'assets/images/home/Bookmark (2).svg',
                                          height: 24,
                                          width: 17,
                                        )
                                            : SvgPicture.asset(
                                          'assets/images/home/Group (5).svg',
                                          height: 20,
                                          width: 15,
                                        ),
                                      );
                                    },),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget room() {
    return Stack(
      children: [
        SizedBox(
          width: 300,
          height: 330,
          child: Image(image: AssetImage('assets/images/home/Mask Group.png')),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 32, left: 196),
          child: Container(
            height: 30,
            width: 70,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              color: MyColors.primary,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset('assets/images/home/Group (4).svg'),
                SizedBox(width: 4),
                MyText(
                  text: '4.8',
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: MyColors.white,
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 220, left: 40),
          child: SizedBox(
            width: 220,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(
                  text: 'Emeralda De Hotel',
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  color: MyColors.white,
                ),
                SizedBox(height: 3),
                MyText(
                  text: 'Paris, France',
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: MyColors.white,
                ),
                SizedBox(height: 3),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        MyText(
                          text: '\$29 ',
                          fontWeight: FontWeight.w700,
                          fontSize: 24,
                          color: MyColors.white,
                        ),
                        MyText(
                          text: '/ per night',
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: MyColors.white,
                        ),
                      ],
                    ),
                    SvgPicture.asset('assets/images/home/Bookmark (1).svg'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
