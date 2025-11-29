import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/home_controller.dart';
import 'package:helia/controllers/recently_booked_controller.dart';
import 'package:helia/controllers/search_page_controller.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_text.dart';

import '../../ui_helper/custom_button.dart';
import '../../ui_helper/custom_textfield.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final SearchPageController searchPageController = Get.put(
    SearchPageController(),
  );
  final RecentlyBookedController recentlyBookedController = Get.put(
    RecentlyBookedController(),
  );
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
              child: Obx(() {
                return  InputField(
                  borderSide:  searchPageController.borderSide.value,
                  bgColors: searchPageController.bgColor.value,
                  onTapped: (){
                    searchPageController.borderSide.value = BorderSide(color: MyColors.primary);
                    searchPageController.searchIconColor.value = MyColors.primary;
                    searchPageController.bgColor.value = Color(0xffEDF9F2);
                    searchPageController.recent.value = true;
                  },
                  onChanged: (on){
                    searchPageController.borderSide.value = BorderSide(color: MyColors.primary);
                    searchPageController.searchIconColor.value = MyColors.primary;
                    searchPageController.bgColor.value = Color(0xffEDF9F2);
                    searchPageController.recent.value = true;
                  },
                  onEditingComplete: (){
                    searchPageController.borderSide.value = BorderSide.none;
                    searchPageController.searchIconColor.value = Color(0xffBDBDBD);
                    searchPageController.bgColor.value = MyColors.grey;
                    FocusScope.of(context).unfocus();
                    searchPageController.recent.value = false;
                  },
                  hintText: 'Search',
                  enable: false,
                  prefixIcon: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [SvgPicture.asset('assets/images/home/Search.svg',color: searchPageController.searchIconColor.value,)],
                  ),
                  suffixIcon: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [InkWell(
                        onTap: (){
                          Get.bottomSheet(
                            Container(
                              width: double.infinity,
                              height: 722,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(40),
                                color: MyColors.white,
                              ),
                              child: Column(
                                children: [
                                  SizedBox(height: 25),
                                  MyText(
                                    text: 'Filter Hotel',
                                    fontWeight: FontWeight.w700,
                                    fontSize: 23,
                                    color: MyColors.black,
                                  ),
                                  SizedBox(height: 10),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 24),
                                    child: Divider(color: MyColors.greyFour),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 24),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        MyText(
                                          text: 'Country',
                                          fontWeight: FontWeight.w700,
                                          fontSize: 18,
                                          color: MyColors.black,
                                        ),
                                        TextButton(
                                          onPressed: () {},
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
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: SizedBox(
                                      width: 440,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(width: 10),
                                          Obx(() {
                                            return Button(
                                              text: 'France',
                                              onTapped: () {
                                                searchPageController.country.value = 0;
                                              },
                                              height: 38,
                                              width: 90,
                                              bg: searchPageController.country == 0
                                                  ? MyColors.primary
                                                  : MyColors.white,
                                              borderSide:
                                              searchPageController.country == 0
                                                  ? BorderSide.none
                                                  : BorderSide(
                                                color: MyColors.primary,
                                                width: 2,
                                              ),
                                              textStyle: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                                fontFamily: 'Urbanist',
                                                color: searchPageController.country == 0
                                                    ? MyColors.white
                                                    : MyColors.primary,
                                              ),
                                            );
                                          }),
                                          Obx(() {
                                            return Button(
                                              text: 'Italia',
                                              onTapped: () {
                                                searchPageController.country.value = 1;
                                              },
                                              height: 38,
                                              width: 90,
                                              bg: searchPageController.country == 1
                                                  ? MyColors.primary
                                                  : MyColors.white,
                                              borderSide:
                                              searchPageController.country == 1
                                                  ? BorderSide.none
                                                  : BorderSide(
                                                color: MyColors.primary,
                                                width: 2,
                                              ),
                                              textStyle: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                                fontFamily: 'Urbanist',
                                                color: searchPageController.country == 1
                                                    ? MyColors.white
                                                    : MyColors.primary,
                                              ),
                                            );
                                          }),
                                          Obx(() {
                                            return Button(
                                              text: 'Turkiye',
                                              onTapped: () {
                                                searchPageController.country.value = 2;
                                              },
                                              height: 38,
                                              width: 90,
                                              bg: searchPageController.country == 2
                                                  ? MyColors.primary
                                                  : MyColors.white,
                                              borderSide:
                                              searchPageController.country == 2
                                                  ? BorderSide.none
                                                  : BorderSide(
                                                color: MyColors.primary,
                                                width: 2,
                                              ),
                                              textStyle: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                                fontFamily: 'Urbanist',
                                                color: searchPageController.country == 2
                                                    ? MyColors.white
                                                    : MyColors.primary,
                                              ),
                                            );
                                          }),
                                          Obx(() {
                                            return Button(
                                              text: 'Germany',
                                              onTapped: () {
                                                searchPageController.country.value = 3;
                                              },
                                              height: 38,
                                              width: 90,
                                              bg: searchPageController.country == 3
                                                  ? MyColors.primary
                                                  : MyColors.white,
                                              borderSide:
                                              searchPageController.country == 3
                                                  ? BorderSide.none
                                                  : BorderSide(
                                                color: MyColors.primary,
                                                width: 2,
                                              ),
                                              textStyle: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                                fontFamily: 'Urbanist',
                                                color: searchPageController.country == 3
                                                    ? MyColors.white
                                                    : MyColors.primary,
                                              ),
                                            );
                                          }),
                                          SizedBox(width: 24),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 15),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 24),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: MyText(
                                        text: 'Sort Results',
                                        fontWeight: FontWeight.w700,
                                        fontSize: 18,
                                        color: MyColors.black,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: SizedBox(
                                      width: 490,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(width: 10),
                                          Obx(() {
                                            return Button(
                                              text: 'Highest Popularity',
                                              onTapped: () {
                                                searchPageController.result.value = 0;
                                              },
                                              height: 38,
                                              width: 150,
                                              bg: searchPageController.result == 0
                                                  ? MyColors.primary
                                                  : MyColors.white,
                                              borderSide: searchPageController.result == 0
                                                  ? BorderSide.none
                                                  : BorderSide(
                                                color: MyColors.primary,
                                                width: 2,
                                              ),
                                              textStyle: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                                fontFamily: 'Urbanist',
                                                color: searchPageController.result == 0
                                                    ? MyColors.white
                                                    : MyColors.primary,
                                              ),
                                            );
                                          }),
                                          Obx(() {
                                            return Button(
                                              text: 'Highest Price',
                                              onTapped: () {
                                                searchPageController.result.value = 1;
                                              },
                                              height: 38,
                                              width: 130,
                                              bg: searchPageController.result == 1
                                                  ? MyColors.primary
                                                  : MyColors.white,
                                              borderSide: searchPageController.result == 1
                                                  ? BorderSide.none
                                                  : BorderSide(
                                                color: MyColors.primary,
                                                width: 2,
                                              ),
                                              textStyle: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                                fontFamily: 'Urbanist',
                                                color: searchPageController.result == 1
                                                    ? MyColors.white
                                                    : MyColors.primary,
                                              ),
                                            );
                                          }),
                                          Obx(() {
                                            return Button(
                                              text: 'Lowest Price',
                                              onTapped: () {
                                                searchPageController.result.value = 2;
                                              },
                                              height: 38,
                                              width: 130,
                                              bg: searchPageController.result == 2
                                                  ? MyColors.primary
                                                  : MyColors.white,
                                              borderSide: searchPageController.result == 2
                                                  ? BorderSide.none
                                                  : BorderSide(
                                                color: MyColors.primary,
                                                width: 2,
                                              ),
                                              textStyle: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                                fontFamily: 'Urbanist',
                                                color: searchPageController.result == 2
                                                    ? MyColors.white
                                                    : MyColors.primary,
                                              ),
                                            );
                                          }),
                                          SizedBox(width: 24),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 15),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 24),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: MyText(
                                        text: 'Price Range Per Night',
                                        fontWeight: FontWeight.w700,
                                        fontSize: 18,
                                        color: MyColors.black,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 30),
                                  Obx(
                                        () => SliderTheme(
                                      data: SliderThemeData(
                                        valueIndicatorColor: MyColors.primary,
                                      ),
                                      child: RangeSlider(
                                        labels: searchPageController.labels.value,
                                        values: searchPageController.values.value,
                                        divisions: 100,
                                        min: 10,
                                        max: 100,
                                        onChanged: (newValue) {
                                          searchPageController.updateRange(newValue);
                                        },
                                        activeColor: MyColors.primary,
                                        inactiveColor: MyColors.greyFour,
                                        padding: EdgeInsets.symmetric(horizontal: 24),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 15),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 24),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: MyText(
                                        text: 'Star Rating',
                                        fontWeight: FontWeight.w700,
                                        fontSize: 18,
                                        color: MyColors.black,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: SizedBox(
                                      width: 460,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(width: 15),
                                          Obx(
                                                () => ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                searchPageController.star == 0
                                                    ? MyColors.primary
                                                    : MyColors.white,
                                                side: searchPageController.star == 0
                                                    ? BorderSide.none
                                                    : BorderSide(
                                                  color: MyColors.primary,
                                                  width: 2,
                                                ),
                                              ),
                                              onPressed: () {
                                                searchPageController.star.value = 0;
                                              },
                                              child: Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    'assets/images/search/Star (white).svg',
                                                    color: searchPageController.star == 0
                                                        ? MyColors.white
                                                        : MyColors.primary,
                                                  ),
                                                  SizedBox(width: 5),
                                                  MyText(
                                                    text: '5',
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 16,
                                                    color: searchPageController.star == 0
                                                        ? MyColors.white
                                                        : MyColors.primary,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Obx(
                                                () => ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                searchPageController.star == 1
                                                    ? MyColors.primary
                                                    : MyColors.white,
                                                side: searchPageController.star == 1
                                                    ? BorderSide.none
                                                    : BorderSide(
                                                  color: MyColors.primary,
                                                  width: 2,
                                                ),
                                              ),
                                              onPressed: () {
                                                searchPageController.star.value = 1;
                                              },
                                              child: Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    'assets/images/search/Star (white).svg',
                                                    color: searchPageController.star == 1
                                                        ? MyColors.white
                                                        : MyColors.primary,
                                                  ),
                                                  SizedBox(width: 5),
                                                  MyText(
                                                    text: '4',
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 16,
                                                    color: searchPageController.star == 1
                                                        ? MyColors.white
                                                        : MyColors.primary,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Obx(
                                                () => ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                searchPageController.star == 2
                                                    ? MyColors.primary
                                                    : MyColors.white,
                                                side: searchPageController.star == 2
                                                    ? BorderSide.none
                                                    : BorderSide(
                                                  color: MyColors.primary,
                                                  width: 2,
                                                ),
                                              ),
                                              onPressed: () {
                                                searchPageController.star.value = 2;
                                              },
                                              child: Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    'assets/images/search/Star (white).svg',
                                                    color: searchPageController.star == 2
                                                        ? MyColors.white
                                                        : MyColors.primary,
                                                  ),
                                                  SizedBox(width: 5),
                                                  MyText(
                                                    text: '3',
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 16,
                                                    color: searchPageController.star == 2
                                                        ? MyColors.white
                                                        : MyColors.primary,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Obx(
                                                () => ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                searchPageController.star == 3
                                                    ? MyColors.primary
                                                    : MyColors.white,
                                                side: searchPageController.star == 3
                                                    ? BorderSide.none
                                                    : BorderSide(
                                                  color: MyColors.primary,
                                                  width: 2,
                                                ),
                                              ),
                                              onPressed: () {
                                                searchPageController.star.value = 3;
                                              },
                                              child: Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    'assets/images/search/Star (white).svg',
                                                    color: searchPageController.star == 3
                                                        ? MyColors.white
                                                        : MyColors.primary,
                                                  ),
                                                  SizedBox(width: 5),
                                                  MyText(
                                                    text: '2',
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 16,
                                                    color: searchPageController.star == 3
                                                        ? MyColors.white
                                                        : MyColors.primary,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Obx(
                                                () => ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                searchPageController.star == 4
                                                    ? MyColors.primary
                                                    : MyColors.white,
                                                side: searchPageController.star == 4
                                                    ? BorderSide.none
                                                    : BorderSide(
                                                  color: MyColors.primary,
                                                  width: 2,
                                                ),
                                              ),
                                              onPressed: () {
                                                searchPageController.star.value = 4;
                                              },
                                              child: Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    'assets/images/search/Star (white).svg',
                                                    color: searchPageController.star == 4
                                                        ? MyColors.white
                                                        : MyColors.primary,
                                                  ),
                                                  SizedBox(width: 5),
                                                  MyText(
                                                    text: '1',
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 16,
                                                    color: searchPageController.star == 4
                                                        ? MyColors.white
                                                        : MyColors.primary,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 24),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 24),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        MyText(
                                          text: 'Facilities',
                                          fontWeight: FontWeight.w700,
                                          fontSize: 18,
                                          color: MyColors.black,
                                        ),
                                        TextButton(
                                          onPressed: () {},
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
                                    width: 500,
                                    height: 30,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 15),
                                      child: ListView.builder(
                                        itemCount: searchPageController.facilities.length,
                                        scrollDirection: Axis.horizontal,
                                        itemBuilder: (context, index) {
                                          return  Row(
                                            children: [
                                              Obx(() => Checkbox(
                                                visualDensity: VisualDensity.compact,
                                                checkColor: MyColors.white,
                                                focusColor: MyColors.primary,
                                                hoverColor: Colors.yellow,
                                                activeColor: MyColors.primary,
                                                overlayColor: WidgetStatePropertyAll(
                                                    MyColors.primary
                                                ),
                                                side: BorderSide(color: MyColors.primary,width: 2),
                                                shape: RoundedRectangleBorder(
                                                  side: BorderSide(color: MyColors.primary, width: 3),
                                                  borderRadius: BorderRadiusGeometry.circular(7),
                                                ),
                                                value: searchPageController.facilitiesTemp[index],
                                                onChanged: (value) {
                                                  searchPageController.check(index,value);
                                                },
                                              ),),
                                              MyText(text: searchPageController.facilities[index], fontWeight: FontWeight.w600, fontSize: 14, color: MyColors.black),
                                            ],
                                          );
                                        },),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 24),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        MyText(
                                          text: 'Accommodation Type',
                                          fontWeight: FontWeight.w700,
                                          fontSize: 18,
                                          color: MyColors.black,
                                        ),
                                        TextButton(
                                          onPressed: () {},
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
                                    width: 500,
                                    height: 30,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 15),
                                      child: ListView.builder(
                                        itemCount: searchPageController.accommodation.length,
                                        scrollDirection: Axis.horizontal,
                                        itemBuilder: (context, index) {
                                          return  Row(
                                            children: [
                                              Obx(() => Checkbox(
                                                visualDensity: VisualDensity.compact,
                                                checkColor: MyColors.white,
                                                focusColor: MyColors.primary,
                                                hoverColor: Colors.yellow,
                                                activeColor: MyColors.primary,
                                                overlayColor: WidgetStatePropertyAll(
                                                    MyColors.primary
                                                ),
                                                side: BorderSide(color: MyColors.primary,width: 2),
                                                shape: RoundedRectangleBorder(
                                                  side: BorderSide(color: MyColors.primary, width: 3),
                                                  borderRadius: BorderRadiusGeometry.circular(7),
                                                ),
                                                value: searchPageController.accommodationTemp[index],
                                                onChanged: (value) {
                                                  searchPageController.accommodationCheck(index,value);
                                                },
                                              ),),
                                              MyText(text: searchPageController.facilities[index], fontWeight: FontWeight.w600, fontSize: 14, color: MyColors.black),
                                            ],
                                          );
                                        },),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 24),
                                    child: Divider(color: MyColors.greyFour,),
                                  ),
                                  SizedBox(height: 10),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 24),
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment
                                          .spaceBetween,
                                      children: [
                                        SizedBox(
                                          height: 45,
                                          width: 130,
                                          child: Button(
                                            onTapped: () {
                                              Get.back();
                                            },
                                            text:
                                            'Reset',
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
                                          height: 45,
                                          width: 130,
                                          child: Button(
                                            text:
                                            'Apply Filter',
                                            onTapped: () {
                                              Get.back();
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 25),
                                ],
                              ),
                            ),
                            backgroundColor: MyColors.white,
                            enableDrag: false,
                            ignoreSafeArea: true,
                            isScrollControlled: true,
                          );
                        },
                        child: SvgPicture.asset('assets/images/home/Filter.svg'))],
                  ),
                );
              },),
            ),
            SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: 570,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(width: 24),
                    Obx(() {
                      return Button(
                        text: 'All Hotel',
                        onTapped: () {
                          searchPageController.selectionButton.value = 0;
                        },
                        height: 38,
                        width: 90,
                        bg: searchPageController.selectionButton == 0
                            ? MyColors.primary
                            : MyColors.white,
                        borderSide: searchPageController.selectionButton == 0
                            ? BorderSide.none
                            : BorderSide(color: MyColors.primary, width: 2),
                        textStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          fontFamily: 'Urbanist',
                          color: searchPageController.selectionButton == 0
                              ? MyColors.white
                              : MyColors.primary,
                        ),
                      );
                    }),
                    Obx(() {
                      return Button(
                        text: 'Recommended',
                        onTapped: () {
                          searchPageController.selectionButton.value = 1;
                        },
                        height: 38,
                        width: 130,
                        bg: searchPageController.selectionButton == 1
                            ? MyColors.primary
                            : MyColors.white,
                        borderSide: searchPageController.selectionButton == 1
                            ? BorderSide.none
                            : BorderSide(color: MyColors.primary, width: 2),
                        textStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          fontFamily: 'Urbanist',
                          color: searchPageController.selectionButton == 1
                              ? MyColors.white
                              : MyColors.primary,
                        ),
                      );
                    }),
                    Obx(() {
                      return Button(
                        text: 'Popular',
                        onTapped: () {
                          searchPageController.selectionButton.value = 2;
                        },
                        height: 38,
                        width: 90,
                        bg: searchPageController.selectionButton == 2
                            ? MyColors.primary
                            : MyColors.white,
                        borderSide: searchPageController.selectionButton == 2
                            ? BorderSide.none
                            : BorderSide(color: MyColors.primary, width: 2),
                        textStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          fontFamily: 'Urbanist',
                          color: searchPageController.selectionButton == 2
                              ? MyColors.white
                              : MyColors.primary,
                        ),
                      );
                    }),
                    Obx(() {
                      return Button(
                        text: 'Trending',
                        onTapped: () {
                          searchPageController.selectionButton.value = 3;
                        },
                        height: 38,
                        width: 90,
                        bg: searchPageController.selectionButton == 3
                            ? MyColors.primary
                            : MyColors.white,
                        borderSide: searchPageController.selectionButton == 3
                            ? BorderSide.none
                            : BorderSide(color: MyColors.primary, width: 2),
                        textStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          fontFamily: 'Urbanist',
                          color: searchPageController.selectionButton == 3
                              ? MyColors.white
                              : MyColors.primary,
                        ),
                      );
                    }),
                    Obx(() {
                      return Button(
                        text: 'Normals',
                        onTapped: () {
                          searchPageController.selectionButton.value = 4;
                        },
                        height: 38,
                        width: 90,
                        bg: searchPageController.selectionButton == 4
                            ? MyColors.primary
                            : MyColors.white,
                        borderSide: searchPageController.selectionButton == 4
                            ? BorderSide.none
                            : BorderSide(color: MyColors.primary, width: 2),
                        textStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          fontFamily: 'Urbanist',
                          color: searchPageController.selectionButton == 4
                              ? MyColors.white
                              : MyColors.primary,
                        ),
                      );
                    }),
                    SizedBox(width: 24),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            searchPageController.recent == true ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  Divider(color: MyColors.greyFour,),
                  SizedBox(height: 15,),
                  Align(
                      alignment: Alignment.centerLeft,
                      child: MyText(text: 'Recent', fontWeight: FontWeight.w700, fontSize: 18, color: MyColors.black)),
                  SizedBox(height: 10,),
                  SizedBox(
                    width: double.infinity,
                    height: 900,
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: searchPageController.recents.length,
                      itemBuilder: (context, index) {
                        return   Obx(() {
                          return  Visibility(
                            visible: searchPageController.recentsValue[index],
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  MyText(text: searchPageController.recents[index], fontWeight: FontWeight.w500, fontSize: 18, color: MyColors.greyFive),
                                  InkWell(
                                      onTap: (){
                                        searchPageController.recentClosed(index);
                                      },
                                      child: SvgPicture.asset('assets/images/search/Auto Layout Horizontal.svg')),
                                ],
                              ),
                            ),
                          );
                        },);
                      },),
                  ),
                ],
              ),
            ) : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyText(
                        text: 'Recommended (586,379)',
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: MyColors.black,
                      ),
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              searchPageController.icon.value = true;
                            },
                            child: Obx(
                                  () => SvgPicture.asset(
                                searchPageController.icon == true
                                    ? 'assets/images/home/Document.svg'
                                    : 'assets/images/home/Document (1).svg',
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          InkWell(
                            onTap: () {
                              searchPageController.icon.value = false;
                            },
                            child: Obx(
                                  () => SvgPicture.asset(
                                searchPageController.icon == true
                                    ? 'assets/images/home/Category.svg'
                                    : 'assets/images/home/Category (1).svg',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Obx(() {
                  return searchPageController.icon == true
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
                                                if (homeController.temp
                                                    .contains(
                                                  homeController
                                                      .recentBook[index]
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
                        gridDelegate:
                        SliverGridDelegateWithMaxCrossAxisExtent(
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
                                                if (recentlyBookedController
                                                    .temp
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
                                                            SizedBox(
                                                              height: 30,
                                                            ),
                                                            MyText(
                                                              text:
                                                              'Add from Bookmark?',
                                                              fontWeight:
                                                              FontWeight
                                                                  .w700,
                                                              fontSize: 23,
                                                              color: MyColors
                                                                  .black,
                                                            ),
                                                            SizedBox(
                                                              height: 20,
                                                            ),
                                                            Divider(
                                                              color: MyColors
                                                                  .greyFour,
                                                            ),
                                                            SizedBox(
                                                              height: 20,
                                                            ),
                                                            Card(
                                                              color: MyColors
                                                                  .white,
                                                              elevation: 0.2,
                                                              child: Container(
                                                                height: 125,
                                                                width: double
                                                                    .infinity,
                                                                decoration: BoxDecoration(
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
                                                                        MainAxisAlignment.center,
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
                                                            SizedBox(
                                                              height: 20,
                                                            ),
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
                                                            SizedBox(
                                                              height: 30,
                                                            ),
                                                            MyText(
                                                              text:
                                                              'Remove from Bookmark?',
                                                              fontWeight:
                                                              FontWeight
                                                                  .w700,
                                                              fontSize: 23,
                                                              color: MyColors
                                                                  .black,
                                                            ),
                                                            SizedBox(
                                                              height: 20,
                                                            ),
                                                            Divider(
                                                              color: MyColors
                                                                  .greyFour,
                                                            ),
                                                            SizedBox(
                                                              height: 20,
                                                            ),
                                                            Card(
                                                              color: MyColors
                                                                  .white,
                                                              elevation: 0.2,
                                                              child: Container(
                                                                height: 125,
                                                                width: double
                                                                    .infinity,
                                                                decoration: BoxDecoration(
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
                                                                        MainAxisAlignment.center,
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
                                                            SizedBox(
                                                              height: 20,
                                                            ),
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
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
