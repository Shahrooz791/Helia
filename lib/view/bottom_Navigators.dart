import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/bottom_navigator_controller.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_text.dart';
import 'package:helia/view/home/home.dart';
import 'package:helia/view/my_hotel/hotel_booking.dart';
import 'package:helia/view/profile_and_settings/profile.dart';
import 'package:helia/view/search/search_page.dart';

class BottomNavigators extends StatefulWidget {
  const BottomNavigators({super.key});

  @override
  State<BottomNavigators> createState() => _BottomNavigatorsState();
}

class _BottomNavigatorsState extends State<BottomNavigators> {
  final BottomNavigatorController bottomNavigatorController = Get.put(
    BottomNavigatorController(),
  );

  List<Widget> screens = [
    Home(),
    SearchPage(),
    HotelBooking(),
    Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        height: 85,
        width: double.infinity,
        color: MyColors.white,
        child: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Obx(() {
                return InkWell(
                  onTap: () {
                    bottomNavigatorController.index.value = 0;
                  },
                  child: bottomNavigatorController.index == 0
                      ? Column(
                          children: [
                            SizedBox(
                              height: 24,
                              width: 24,
                              child: SvgPicture.asset(
                                'assets/images/bottom_navigators/Home (1).svg',
                              ),
                            ),
                            MyText(
                              text: 'Home',
                              fontWeight: FontWeight.w500,
                              fontSize: 10,
                              color: MyColors.primary,
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            SizedBox(
                              height: 24,
                              width: 24,
                              child: SvgPicture.asset(
                                'assets/images/bottom_navigators/Home.svg',
                              ),
                            ),
                            MyText(
                              text: 'Home',
                              fontWeight: FontWeight.w500,
                              fontSize: 10,
                              color: MyColors.darkGrey,
                            ),
                          ],
                        ),
                );
              }),
              Obx(() {
                return InkWell(
                  onTap: () {
                    bottomNavigatorController.index.value = 1;
                  },
                  child: bottomNavigatorController.index == 1
                      ? Column(
                          children: [
                            SizedBox(
                              height: 24,
                              width: 24,
                              child: SvgPicture.asset(
                                'assets/images/bottom_navigators/Search (1).svg',
                              ),
                            ),
                            MyText(
                              text: 'Search',
                              fontWeight: FontWeight.w500,
                              fontSize: 10,
                              color: MyColors.primary,
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            SizedBox(
                              height: 24,
                              width: 24,
                              child: SvgPicture.asset(
                                'assets/images/bottom_navigators/Search.svg',
                              ),
                            ),
                            MyText(
                              text: 'Search',
                              fontWeight: FontWeight.w500,
                              fontSize: 10,
                              color: MyColors.darkGrey,
                            ),
                          ],
                        ),
                );
              }),
              Obx(() {
                return InkWell(
                  onTap: () {
                    bottomNavigatorController.index.value = 2;
                  },
                  child: bottomNavigatorController.index == 2
                      ? Column(
                          children: [
                            SizedBox(
                              height: 24,
                              width: 24,
                              child: SvgPicture.asset(
                                'assets/images/bottom_navigators/Document (1).svg',
                              ),
                            ),
                            MyText(
                              text: 'Booking',
                              fontWeight: FontWeight.w500,
                              fontSize: 10,
                              color: MyColors.primary,
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            SizedBox(
                              height: 24,
                              width: 24,
                              child: SvgPicture.asset(
                                'assets/images/bottom_navigators/Document.svg',
                              ),
                            ),
                            MyText(
                              text: 'Booking',
                              fontWeight: FontWeight.w500,
                              fontSize: 10,
                              color: MyColors.darkGrey,
                            ),
                          ],
                        ),
                );
              }),
              Obx(() {
                return InkWell(
                  onTap: () {
                    bottomNavigatorController.index.value = 3;
                  },
                  child: bottomNavigatorController.index == 3
                      ? Column(
                          children: [
                            SizedBox(
                              height: 24,
                              width: 24,
                              child: SvgPicture.asset(
                                'assets/images/bottom_navigators/Profile (1).svg',
                              ),
                            ),
                            MyText(
                              text: 'Profile',
                              fontWeight: FontWeight.w500,
                              fontSize: 10,
                              color: MyColors.primary,
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            SizedBox(
                              height: 24,
                              width: 24,
                              child: SvgPicture.asset(
                                'assets/images/bottom_navigators/Profile.svg',
                              ),
                            ),
                            MyText(
                              text: 'Profile',
                              fontWeight: FontWeight.w500,
                              fontSize: 10,
                              color: MyColors.darkGrey,
                            ),
                          ],
                        ),
                );
              }),
            ],
          ),
        ),
      ),
      body: Obx(() => screens[bottomNavigatorController.index.value]),
    );
  }
}
