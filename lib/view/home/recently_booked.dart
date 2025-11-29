import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/home_controller.dart';
import 'package:helia/controllers/recently_booked_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import '../../ui_helper/custom_back_arrow_button.dart';
import '../../ui_helper/custom_colors.dart';
import '../../ui_helper/custom_text.dart';

class RecentlyBooked extends StatefulWidget {
  const RecentlyBooked({super.key});

  @override
  State<RecentlyBooked> createState() => _RecentlyBookedState();
}

class _RecentlyBookedState extends State<RecentlyBooked> {



  final HomeController homeController = Get.put(HomeController());
  final RecentlyBookedController recentlyBookedController = Get.put(
    RecentlyBookedController(),
  );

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
                      BackArrowButton(),
                      MyText(
                        text: 'Recently Booked',
                        fontWeight: FontWeight.w400,
                        fontSize: 22,
                        color: MyColors.black,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                            recentlyBookedController.icon.value = true;
                        },
                        child: Obx(() => SvgPicture.asset(
                          recentlyBookedController.icon == true
                              ? 'assets/images/home/Document.svg'
                              : 'assets/images/home/Document (1).svg',
                        ),),
                      ),
                      SizedBox(width: 8),
                      InkWell(
                        onTap: () {
                            recentlyBookedController.icon.value = false;
                        },
                        child: Obx(() => SvgPicture.asset(
                          recentlyBookedController.icon == true
                              ? 'assets/images/home/Category.svg'
                              : 'assets/images/home/Category (1).svg',
                        ),),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Obx(() {
              return  recentlyBookedController.icon == true
                  ? SizedBox(
                width: double.infinity,
                height: 750,
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  primary: false,
                  itemCount: homeController.recentBook.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 5,
                      ),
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
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SizedBox(
                                        height: 90,
                                        width: 90,
                                        child: Image(
                                          image: AssetImage(
                                            homeController
                                                .recentBook[index][5],
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          MyText(
                                            text: homeController
                                                .recentBook[index][0],
                                            fontWeight: FontWeight.w700,
                                            fontSize: 18,
                                            color: MyColors.black,
                                          ),
                                          SizedBox(height: 10),
                                          MyText(
                                            text: homeController
                                                .recentBook[index][1],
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
                                                text: homeController
                                                    .recentBook[index][2],
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
                                                color: MyColors.primary,
                                              ),
                                              SizedBox(width: 8),
                                              MyText(
                                                text: homeController
                                                    .recentBook[index][3],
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
                                    mainAxisAlignment:
                                    MainAxisAlignment.center,
                                    children: [
                                      MyText(
                                        text: homeController
                                            .recentBook[index][4],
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
                                        return InkWell(
                                          onTap: () {
                                            if (homeController.temp.contains(
                                              homeController.recentBook[index]
                                                  .toString(),
                                            )) {
                                              homeController.remove(
                                                homeController
                                                    .recentBook[index]
                                                    .toString(),
                                              );
                                            } else {
                                              homeController.add(
                                                homeController
                                                    .recentBook[index]
                                                    .toString(),
                                              );
                                            }
                                          },
                                          child:
                                          homeController.temp.contains(
                                            homeController
                                                .recentBook[index]
                                                .toString(),
                                          )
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
                                      }),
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
              )
                  : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SizedBox(
                  width: double.infinity,
                  height: 800,
                  child: GridView.builder(
                    itemCount: 6,
                    padding: EdgeInsets.zero,
                    primary: false,
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      maxCrossAxisExtent: 200,
                      mainAxisExtent: 240,
                    ),
                    itemBuilder: (context, index) {
                      return Card(
                        color: MyColors.white,
                        elevation: 0.2,
                        child: InkWell(
                          onTap: (){
                            Get.toNamed('/HotelDetail');
                          },
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            height: 240,
                            width: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                children: [
                                  Image(
                                    image: AssetImage(
                                      recentlyBookedController
                                          .booked[index][0],
                                    ),
                                    width: 120,
                                    height: 100,
                                  ),
                                  SizedBox(height: 10),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 5),
                                    child: MyText(
                                      text: recentlyBookedController
                                          .booked[index][1],
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15,
                                      color: MyColors.black,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Row(
                                    children: [
                                      SizedBox(width: 5),
                                      SvgPicture.asset(
                                        'assets/images/home/Star.svg',
                                      ),
                                      SizedBox(width: 2),
                                      MyText(
                                        text: recentlyBookedController
                                            .booked[index][2],
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,
                                        color: MyColors.primary,
                                      ),
                                      SizedBox(width: 8),
                                      MyText(
                                        text: recentlyBookedController
                                            .booked[index][3],
                                        fontWeight: FontWeight.w400,
                                        fontSize: 10,
                                        color: MyColors.darkGreyTwo,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 2),
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          SizedBox(width: 5),
                                          MyText(
                                            text: recentlyBookedController
                                                .booked[index][4],
                                            fontWeight: FontWeight.w700,
                                            fontSize: 20,
                                            color: MyColors.primary,
                                          ),
                                          MyText(
                                            text: ' / night',
                                            fontWeight: FontWeight.w400,
                                            fontSize: 10,
                                            color: MyColors.darkGreyTwo,
                                          ),
                                        ],
                                      ),
                                      Obx(() {
                                        return InkWell(
                                          onTap: () {
                                            if (recentlyBookedController.temp
                                                .contains(
                                              recentlyBookedController
                                                  .booked[index]
                                                  .toString(),
                                            )) {
                                              Get.bottomSheet(
                                                Container(
                                                  height: 350,
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                    color: MyColors.white,
                                                    borderRadius:
                                                    BorderRadius.circular(
                                                      40,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 24,
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        SizedBox(height: 30),
                                                        MyText(
                                                          text:
                                                          'Add from Bookmark?',
                                                          fontWeight:
                                                          FontWeight.w700,
                                                          fontSize: 23,
                                                          color:
                                                          MyColors.black,
                                                        ),
                                                        SizedBox(height: 20),
                                                        Divider(
                                                          color: MyColors
                                                              .greyFour,
                                                        ),
                                                        SizedBox(height: 20),
                                                        Card(
                                                          color:
                                                          MyColors.white,
                                                          elevation: 0.2,
                                                          child: Container(
                                                            height: 125,
                                                            width: double
                                                                .infinity,
                                                            decoration:
                                                            BoxDecoration(
                                                              color: Colors
                                                                  .white,
                                                              borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ),
                                                            ),
                                                            child: Padding(
                                                              padding:
                                                              const EdgeInsets.all(
                                                                10,
                                                              ),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                                children: [
                                                                  Row(
                                                                    children: [
                                                                      SizedBox(
                                                                        height:
                                                                        90,
                                                                        width:
                                                                        90,
                                                                        child: Image(
                                                                          image: AssetImage(
                                                                            recentlyBookedController.booked[index][0],
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      SizedBox(
                                                                        width:
                                                                        10,
                                                                      ),
                                                                      Column(
                                                                        crossAxisAlignment:
                                                                        CrossAxisAlignment.start,
                                                                        mainAxisAlignment:
                                                                        MainAxisAlignment.center,
                                                                        children: [
                                                                          SizedBox(
                                                                            width: 150,
                                                                            child: Text(
                                                                              recentlyBookedController.booked[index][1],
                                                                              maxLines: 1,
                                                                              overflow: TextOverflow.visible,
                                                                              style: TextStyle(
                                                                                fontSize: 15,
                                                                                fontWeight: FontWeight.w700,
                                                                                color: MyColors.black,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          SizedBox(
                                                                            height: 10,
                                                                          ),
                                                                          MyText(
                                                                            text: recentlyBookedController.booked[index][3],
                                                                            fontWeight: FontWeight.w400,
                                                                            fontSize: 13,
                                                                            color: MyColors.darkGreyTwo,
                                                                          ),
                                                                          SizedBox(
                                                                            height: 10,
                                                                          ),
                                                                          Row(
                                                                            children: [
                                                                              SvgPicture.asset(
                                                                                'assets/images/home/Star.svg',
                                                                              ),
                                                                              SizedBox(
                                                                                width: 3,
                                                                              ),
                                                                              MyText(
                                                                                text: recentlyBookedController.booked[index][2],
                                                                                fontWeight: FontWeight.w600,
                                                                                fontSize: 14,
                                                                                color: MyColors.primary,
                                                                              ),
                                                                              SizedBox(
                                                                                width: 8,
                                                                              ),
                                                                              MyText(
                                                                                text: '(4,378 reviews)',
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
                                                                    mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                    children: [
                                                                      MyText(
                                                                        text:
                                                                        recentlyBookedController.booked[index][4],
                                                                        fontWeight:
                                                                        FontWeight.w700,
                                                                        fontSize:
                                                                        20,
                                                                        color:
                                                                        MyColors.primary,
                                                                      ),
                                                                      SizedBox(
                                                                        height:
                                                                        4,
                                                                      ),
                                                                      MyText(
                                                                        text:
                                                                        '/ night',
                                                                        fontWeight:
                                                                        FontWeight.w400,
                                                                        fontSize:
                                                                        10,
                                                                        color:
                                                                        MyColors.darkGreyTwo,
                                                                      ),
                                                                      SizedBox(
                                                                        height:
                                                                        19,
                                                                      ),
                                                                      SvgPicture.asset(
                                                                        'assets/images/home/Bookmark (2).svg',
                                                                        height:
                                                                        24,
                                                                        width:
                                                                        17,
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(height: 20),
                                                        Row(
                                                          mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                          children: [
                                                            SizedBox(
                                                              height: 50,
                                                              width: 140,
                                                              child: Button(
                                                                onTapped: () {
                                                                  Get.back();
                                                                },
                                                                text:
                                                                'Cancel',
                                                                bg: MyColors
                                                                    .lightGreen,
                                                                textStyle: TextStyle(
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                                  fontSize:
                                                                  16,
                                                                  color: MyColors
                                                                      .primary,
                                                                ),
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              height: 50,
                                                              width: 140,
                                                              child: Button(
                                                                text:
                                                                'Yes, Add',
                                                                onTapped: () {
                                                                  Get.back();
                                                                  recentlyBookedController.remove(
                                                                    recentlyBookedController
                                                                        .booked[index]
                                                                        .toString(),
                                                                  );
                                                                },
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              );
                                            } else {
                                              Get.bottomSheet(
                                                Container(
                                                  height: 350,
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                    color: MyColors.white,
                                                    borderRadius:
                                                    BorderRadius.circular(
                                                      40,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 24,
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        SizedBox(height: 30),
                                                        MyText(
                                                          text:
                                                          'Remove from Bookmark?',
                                                          fontWeight:
                                                          FontWeight.w700,
                                                          fontSize: 23,
                                                          color:
                                                          MyColors.black,
                                                        ),
                                                        SizedBox(height: 20),
                                                        Divider(
                                                          color: MyColors
                                                              .greyFour,
                                                        ),
                                                        SizedBox(height: 20),
                                                        Card(
                                                          color:
                                                          MyColors.white,
                                                          elevation: 0.2,
                                                          child: Container(
                                                            height: 125,
                                                            width: double
                                                                .infinity,
                                                            decoration:
                                                            BoxDecoration(
                                                              color: Colors
                                                                  .white,
                                                              borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ),
                                                            ),
                                                            child: Padding(
                                                              padding:
                                                              const EdgeInsets.all(
                                                                10,
                                                              ),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                                children: [
                                                                  Row(
                                                                    children: [
                                                                      SizedBox(
                                                                        height:
                                                                        90,
                                                                        width:
                                                                        90,
                                                                        child: Image(
                                                                          image: AssetImage(
                                                                            recentlyBookedController.booked[index][0],
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      SizedBox(
                                                                        width:
                                                                        10,
                                                                      ),
                                                                      Column(
                                                                        crossAxisAlignment:
                                                                        CrossAxisAlignment.start,
                                                                        mainAxisAlignment:
                                                                        MainAxisAlignment.center,
                                                                        children: [
                                                                          SizedBox(
                                                                            width: 150,
                                                                            child: Text(
                                                                              recentlyBookedController.booked[index][1],
                                                                              maxLines: 1,
                                                                              overflow: TextOverflow.visible,
                                                                              style: TextStyle(
                                                                                fontSize: 15,
                                                                                fontWeight: FontWeight.w700,
                                                                                color: MyColors.black,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          SizedBox(
                                                                            height: 10,
                                                                          ),
                                                                          MyText(
                                                                            text: recentlyBookedController.booked[index][3],
                                                                            fontWeight: FontWeight.w400,
                                                                            fontSize: 13,
                                                                            color: MyColors.darkGreyTwo,
                                                                          ),
                                                                          SizedBox(
                                                                            height: 10,
                                                                          ),
                                                                          Row(
                                                                            children: [
                                                                              SvgPicture.asset(
                                                                                'assets/images/home/Star.svg',
                                                                              ),
                                                                              SizedBox(
                                                                                width: 3,
                                                                              ),
                                                                              MyText(
                                                                                text: recentlyBookedController.booked[index][2],
                                                                                fontWeight: FontWeight.w600,
                                                                                fontSize: 14,
                                                                                color: MyColors.primary,
                                                                              ),
                                                                              SizedBox(
                                                                                width: 8,
                                                                              ),
                                                                              MyText(
                                                                                text: '(4,378 reviews)',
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
                                                                    mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                    children: [
                                                                      MyText(
                                                                        text:
                                                                        recentlyBookedController.booked[index][4],
                                                                        fontWeight:
                                                                        FontWeight.w700,
                                                                        fontSize:
                                                                        20,
                                                                        color:
                                                                        MyColors.primary,
                                                                      ),
                                                                      SizedBox(
                                                                        height:
                                                                        4,
                                                                      ),
                                                                      MyText(
                                                                        text:
                                                                        '/ night',
                                                                        fontWeight:
                                                                        FontWeight.w400,
                                                                        fontSize:
                                                                        10,
                                                                        color:
                                                                        MyColors.darkGreyTwo,
                                                                      ),
                                                                      SizedBox(
                                                                        height:
                                                                        19,
                                                                      ),
                                                                      SvgPicture.asset(
                                                                        'assets/images/home/Bookmark (2).svg',
                                                                        height:
                                                                        24,
                                                                        width:
                                                                        17,
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(height: 20),
                                                        Row(
                                                          mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                          children: [
                                                            SizedBox(
                                                              height: 50,
                                                              width: 140,
                                                              child: Button(
                                                                onTapped: () {
                                                                  Get.back();
                                                                },
                                                                text:
                                                                'Cancel',
                                                                bg: MyColors
                                                                    .lightGreen,
                                                                textStyle: TextStyle(
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                                  fontSize:
                                                                  16,
                                                                  color: MyColors
                                                                      .primary,
                                                                ),
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              height: 50,
                                                              width: 140,
                                                              child: Button(
                                                                text:
                                                                'Yes, Remove',
                                                                onTapped: () {
                                                                  Get.back();
                                                                  recentlyBookedController.add(
                                                                    recentlyBookedController
                                                                        .booked[index]
                                                                        .toString(),
                                                                  );
                                                                },
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                          },
                                          child:
                                          recentlyBookedController.temp
                                              .contains(
                                            recentlyBookedController
                                                .booked[index]
                                                .toString(),
                                          )
                                              ? SvgPicture.asset(
                                            'assets/images/home/Group (5).svg',
                                            height: 20,
                                            width: 15,
                                          )
                                              : SvgPicture.asset(
                                            'assets/images/home/Bookmark (2).svg',
                                            height: 24,
                                            width: 17,
                                          ),
                                        );
                                      }),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            },),
          ],
        ),
      ),
    );
  }
}
