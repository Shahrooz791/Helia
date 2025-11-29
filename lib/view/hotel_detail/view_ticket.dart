import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:dotted_line/dotted_line.dart';
import '../../ui_helper/custom_text.dart';

class ViewTicket extends StatefulWidget {
  const ViewTicket({super.key});

  @override
  State<ViewTicket> createState() => _ViewTicketState();
}

class _ViewTicketState extends State<ViewTicket> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                SizedBox(height: 66),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    BackButton(
                      onPressed: (){
                        Get.toNamed('/HotelDetail');
                      },
                    ),
                    SizedBox(width: 13),
                    MyText(
                      text: 'Ticket',
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                      color: MyColors.black,
                    ),
                  ],
                ),
                SizedBox(height: 28),
                Container(
                  height: 543,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: MyColors.white,
                    border: Border.fromBorderSide(BorderSide(color: MyColors.greyFour)),
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 26,),
                      MyText(text: 'Royal President Hotel', fontWeight: FontWeight.w700, fontSize: 17, color: MyColors.black),
                      Image(image: AssetImage('assets/images/hotel_detail/Frame (12).png'),height: 221,width: 221,),
                      SizedBox(height: 15,),
                      DottedLine(
                        dashColor: Color(0xffDADEE3),
                      ),
                      SizedBox(height: 46,),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 31),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    MyText(text: 'Name', fontWeight: FontWeight.w400, fontSize: 13, color: MyColors.greyFive),
                                    MyText(text: 'Daniel Austin', fontWeight: FontWeight.w600, fontSize: 15, color: MyColors.black),
                                  ],
                                ),
                                SizedBox(width: 40,),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    MyText(text: 'Phone Number', fontWeight: FontWeight.w400, fontSize: 13, color: MyColors.greyFive),
                                    MyText(text: '+1 111 467 378 399', fontWeight: FontWeight.w600, fontSize: 15, color: MyColors.black),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(height: 23,),
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    MyText(text: 'Check in', fontWeight: FontWeight.w400, fontSize: 13, color: MyColors.greyFive),
                                    MyText(text: 'Dec 16, 2024', fontWeight: FontWeight.w600, fontSize: 15, color: MyColors.black),
                                  ],
                                ),
                                SizedBox(width: 44,),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    MyText(text: 'Check out', fontWeight: FontWeight.w400, fontSize: 13, color: MyColors.greyFive),
                                    MyText(text: 'Dec 20, 2024', fontWeight: FontWeight.w600, fontSize: 15, color: MyColors.black),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(height: 23,),
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    MyText(text: 'Hotel', fontWeight: FontWeight.w400, fontSize: 13, color: MyColors.greyFive),
                                    MyText(text: 'Royale President', fontWeight: FontWeight.w600, fontSize: 15, color: MyColors.black),
                                  ],
                                ),
                                SizedBox(width: 19,),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    MyText(text: 'Guest', fontWeight: FontWeight.w400, fontSize: 13, color: MyColors.greyFive),
                                    MyText(text: '3', fontWeight: FontWeight.w600, fontSize: 15, color: MyColors.black),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 28,),
                Button(text: 'Download Ticket',onTapped: (){
                  Get.toNamed('/HotelDetail');
                },),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 412,left: 4),
            child: Container(
              height:34,
              width: 34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.fromBorderSide(BorderSide(color: MyColors.greyFour,),),
                color: MyColors.white,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 412,left: 4),
            child: Container(
              height: 34,
              width: 16,
              decoration: BoxDecoration(
                color: MyColors.white,
              ),
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 412,right: 4),
              child: Container(
                height:34,
                width: 34,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.fromBorderSide(BorderSide(color: MyColors.greyFour,),),
                  color: MyColors.white,
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 412,right: 4),
              child: Container(
                height: 34,
                width: 16,
                decoration: BoxDecoration(
                  color: MyColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
