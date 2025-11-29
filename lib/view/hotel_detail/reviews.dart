import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:helia/controllers/reviews_controller.dart';
import 'package:helia/controllers/search_page_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';

import '../../ui_helper/custom_text.dart';

class Reviews extends StatefulWidget {
  const Reviews({super.key});

  @override
  State<Reviews> createState() => _ReviewsState();
}

class _ReviewsState extends State<Reviews> {

  final ReviewsController reviewsController = Get.put(ReviewsController());



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 66,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      BackButton(),
                      SizedBox(width: 13,),
                      MyText(text: 'Review', fontWeight: FontWeight.w700, fontSize: 20, color: MyColors.black),
                    ],
                  ),
                  InkWell(
                      onTap: (){
                        Get.bottomSheet(
                          isScrollControlled: true,
                          Container(
                          height: 580,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(40),
                            color: MyColors.white,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              children: [
                                SizedBox(height: 6,),
                                Container(
                                  height: 2,
                                  width: 31,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    color: MyColors.greyThree,
                                  ),
                                ),
                                SizedBox(height: 20,),
                                MyText(text: 'Rate the Hotel ', fontWeight: FontWeight.w700 , fontSize: 20, color: MyColors.black),
                                SizedBox(height: 20,),
                                Divider(
                                  color: MyColors.greyFour,
                                ),
                                SizedBox(height: 20,),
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
                                                    'assets/images/hotel_detail/Mask Group (13).png',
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
                                                      'Royale President',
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
                                                    text: 'Paris, France',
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
                                                        text: '4.8',
                                                        fontWeight: FontWeight.w600,
                                                        fontSize: 14,
                                                        color: MyColors.primary,
                                                      ),
                                                      SizedBox(
                                                        width: 8,
                                                      ),
                                                      MyText(
                                                        text: '(4,981 reviews)',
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
                                                .start,
                                            children: [
                                              SizedBox(height: 12,),
                                              MyText(
                                                text:
                                                '\$29',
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

                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 20,),
                                MyText(text: 'Please give your rating & review', fontWeight: FontWeight.w700 , fontSize: 17, color: MyColors.black),
                                SizedBox(height: 20,),
                                SizedBox(
                                  height: 27,
                                  width: 238,
                                  child: ListView.builder(
                                    primary: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    padding: EdgeInsets.zero,
                                    scrollDirection: Axis.horizontal,
                                    itemCount: 5,
                                    itemBuilder: (context, index) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 11.5),
                                      child: Obx(() => InkWell(
                                        onTap: (){
                                          reviewsController.rate.value = index;
                                        },
                                        child: SvgPicture.asset(
                                          index > reviewsController.rate.value
                                              ? 'assets/images/hotel_detail/Star.svg'
                                              : 'assets/images/hotel_detail/Star (1).svg',height: 27,width: 27,),
                                      ),),
                                    ) ;
                                  },),
                                ),
                                SizedBox(height: 20,),
                                Container(
                                  height: 69,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: MyColors.grey,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(17),
                                    child: MyText(text: "The rooms are very comfortable and the natural views are amazing, can't wait to come back again!", fontWeight: FontWeight.w600, fontSize: 12, color: MyColors.black),
                                  ),
                                ),
                                SizedBox(height: 20,),
                                Button(text: 'Rate now',height: 47,onTapped: (){
                                  Get.back();
                                },),
                                SizedBox(height: 10,),
                                Button(text: 'Later',height: 47,bg: MyColors.lightGreen,textStyle: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: MyColors.primary,
                                ),onTapped: (){
                                  Get.back();
                                },),
                                SizedBox(height: 25,),
                              ],
                            ),
                          ),
                        ),);
                      },
                      child: SvgPicture.asset('assets/images/hotel_detail/Auto Layout Horizontal.svg',height: 24,width: 23,)),
                ],
              ),
            ),
            SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: SizedBox(
                height: 32,
                width: double.infinity,
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  primary: false,
                  itemCount: reviewsController.review.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                  return  Obx(
                        () => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          backgroundColor:
                          reviewsController.star == index
                              ? MyColors.primary
                              : MyColors.white,
                          side: reviewsController.star == index
                              ? BorderSide.none
                              : BorderSide(
                            color: MyColors.primary,
                            width: 2,
                          ),
                                            ),
                                            onPressed: () {
                          reviewsController.star.value = index;
                                            },
                                            child: Row(
                          children: [
                            SvgPicture.asset(
                              'assets/images/search/Star (white).svg',
                              height: 10,
                              width: 10,
                              color: reviewsController.star == index
                                  ? MyColors.white
                                  : MyColors.primary,
                            ),
                            SizedBox(width: 5),
                            MyText(
                              text: reviewsController.review[index],
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              color: reviewsController.star == index
                                  ? MyColors.white
                                  : MyColors.primary,
                            ),
                          ],
                                            ),
                                          ),
                        ),
                  );
                },),
              ),
            ),
            SizedBox(height: 17,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyText(
                        text: 'Rating',
                        fontWeight: FontWeight.w700,
                        fontSize: 17,
                        color: MyColors.black,
                      ),
                      Row(
                        children: [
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
                    ],
                  ),
                  SizedBox(height: 9,),
                  SizedBox(
                    width: double.infinity,
                    height: 700,
                    child: ListView.builder(
                      itemCount: reviewsController.reviewDetails.length,
                      padding: EdgeInsets.zero,
                      primary: true,
                      itemBuilder: (context, index) {
                      return  Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.5),
                        child: Card(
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
                                          Image(image: AssetImage(reviewsController.reviewDetails[index][0]),height: 41,width: 40,),
                                          SizedBox(width: 13,),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              MyText(text: reviewsController.reviewDetails[index][1], fontWeight: FontWeight.w700, fontSize: 13, color: MyColors.black),
                                              MyText(text: reviewsController.reviewDetails[index][2], fontWeight: FontWeight.w500, fontSize: 10, color: MyColors.darkGreyTwo),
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
                                              text: reviewsController.reviewDetails[index][3],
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
                                    text: reviewsController.reviewDetails[index][4],
                                    fontWeight: FontWeight.w400,
                                    fontSize: 11,
                                    color: MyColors.black,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
