import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';

import '../../ui_helper/custom_text.dart';

class ConfirmPayment extends StatefulWidget {
  const ConfirmPayment({super.key});

  @override
  State<ConfirmPayment> createState() => _ConfirmPaymentState();
}

class _ConfirmPaymentState extends State<ConfirmPayment> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 66),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                BackButton(),
                SizedBox(width: 13),
                MyText(
                  text: 'Payment',
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                  color: MyColors.black,
                ),
              ],
            ),
            SizedBox(height: 5),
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
                            .center,
                        children: [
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
                          SizedBox(
                            height:
                            19,
                          ),
                          SvgPicture.asset(
                            'assets/images/home/Bookmark.svg',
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
            SizedBox(height: 23),
            Card(
              color:
              MyColors.white,
              elevation: 0.2,
              child: Container(
                height: 133,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadiusGeometry.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(text: 'Check in', fontWeight: FontWeight.w600, fontSize: 13, color: MyColors.darkGreyTwo),
                          MyText(text: 'December 16, 2024', fontWeight: FontWeight.w700, fontSize: 15, color: MyColors.black),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(text: 'Check out', fontWeight: FontWeight.w600, fontSize: 13, color: MyColors.darkGreyTwo),
                          MyText(text: 'December 20, 2024', fontWeight: FontWeight.w700, fontSize: 15, color: MyColors.black),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(text: 'Guest', fontWeight: FontWeight.w600, fontSize: 13, color: MyColors.darkGreyTwo),
                          MyText(text: '3', fontWeight: FontWeight.w700, fontSize: 15, color: MyColors.black),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 23),
            Card(
              color:
              MyColors.white,
              elevation: 0.2,
              child: Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadiusGeometry.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(text: '5 Nights', fontWeight: FontWeight.w600, fontSize: 13, color: MyColors.darkGreyTwo),
                          MyText(text: '\$435.00', fontWeight: FontWeight.w700, fontSize: 15, color: MyColors.black),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(text: 'Taxes & Fees (10%)', fontWeight: FontWeight.w600, fontSize: 13, color: MyColors.darkGreyTwo),
                          MyText(text: '\$44.50', fontWeight: FontWeight.w700, fontSize: 15, color: MyColors.black),
                        ],
                      ),
                      Divider(
                        color: MyColors.greyFour,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(text: 'Total', fontWeight: FontWeight.w600, fontSize: 13, color: MyColors.darkGreyTwo),
                          MyText(text: '\$479.50', fontWeight: FontWeight.w700, fontSize: 15, color: MyColors.black),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 23),
            Card(
              color:
              MyColors.white,
              elevation: 0.2,
              child: Container(
                height: 69,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadiusGeometry.circular(16),
                  color: MyColors.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 22),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SizedBox(width: 20,),
                          Image(image: AssetImage('assets/images/hotel_detail/Image (2).png')),
                          SizedBox(width: 10,),
                          MyText(text: '•••• •••• •••• •••• 4679', fontWeight: FontWeight.w700, fontSize: 15, color: MyColors.black),
                        ],
                      ),
                      Row(
                        children: [
                          MyText(text: 'Change', fontWeight: FontWeight.w600, fontSize: 13, color: MyColors.primary),
                          SizedBox(width: 26,),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 25),
            Button(text: 'Confirm Payment',onTapped: (){
              Get.dialog(
                Center(
                  child: Material(
                    color: Colors.transparent,
                    child: Container(
                    height: 469,
                    width: 285,
                    decoration: BoxDecoration(
                      color: MyColors.white,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 34,left: 64,right: 64),
                          child: Image(image: AssetImage('assets/images/hotel_detail/Group (3).png'),height: 155,width: 155,),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 26),
                          child: Column(
                            children: [
                              SizedBox(height: 27,),
                              MyText(text: 'Payment Successful!', fontWeight: FontWeight.w700, fontSize: 20, color: MyColors.primary),
                              SizedBox(height: 13,),
                              MyText(text: 'Successfully made payment and hotel booking',textAlign: TextAlign.center  , fontWeight: FontWeight.w400, fontSize: 15, color: MyColors.black),
                              SizedBox(height: 27,),
                              Button(text: 'View Ticket',onTapped: (){
                                Get.toNamed('/ViewTicket');
                              },),
                              SizedBox(height: 10,),
                              Button(text: 'Cancel',bg: MyColors.lightGreen,textStyle: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: MyColors.primary,
                              ),onTapped: (){
                                Get.back();
                              },),
                            ],
                          ),
                        ),
                      ],
                    ),
                                  ),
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
