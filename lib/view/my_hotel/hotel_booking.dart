import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/hotel_booking_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_text.dart';

class HotelBooking extends StatefulWidget {
  const HotelBooking({super.key});

  @override
  State<HotelBooking> createState() => _HotelBookingState();
}

class _HotelBookingState extends State<HotelBooking> {

  final HotelBookingController hotelBookingController = Get.put(HotelBookingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 63,),
              Row(
                children: [
                  SvgPicture.asset('assets/images/my_hotel/Type=Logo Default, Component=Logo.svg',height: 27,width: 27,),
                  SizedBox(width: 13,),
                  MyText(text: 'My Booking', fontWeight: FontWeight.w700, fontSize: 20, color: MyColors.black),
                  Spacer(),
                  SvgPicture.asset('assets/images/my_hotel/Auto Layout Horizontal.svg',height: 24,width: 24,),
                ],
              ),
              SizedBox(height: 30,),
              SizedBox(
                height: 38,
                width: double.infinity,
                child: ListView.builder(
                  itemCount: hotelBookingController.text.length,
                  padding: EdgeInsets.zero,
                  scrollDirection: Axis.horizontal,
                  primary: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                  return  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Obx(() => SizedBox(
                      height: 38,
                      width: 100,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          backgroundColor:
                          hotelBookingController.select == index
                              ? MyColors.primary
                              : MyColors.white,
                          side: hotelBookingController.select == index
                              ? BorderSide.none
                              : BorderSide(
                            color: MyColors.primary,
                            width: 2,
                          ),
                        ),
                        onPressed: () {
                          hotelBookingController.select.value = index;
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            MyText(
                              text: hotelBookingController.text[index],
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              color: hotelBookingController.select == index
                                  ? MyColors.white
                                  : MyColors.primary,
                            ),
                          ],
                        ),
                      ),
                    ),),
                  );
                },),
              ),
              SizedBox(height: 20,),
              Obx(() {
                return hotelBookingController.select == 0 ? ongoing() : hotelBookingController.select == 1 ? completed() : canceled() ;
              },),
            ],
          ),
        ),
      ),
    );
  }
  Widget ongoing(){
    return SizedBox(
      width: double.infinity,
      height: 700,
      child: ListView.builder(
        primary: false,
        itemCount: hotelBookingController.ongoingData.length,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return  Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.5),
            child: Card(
              elevation: 0.2,
              color: MyColors.white,
              margin: EdgeInsets.zero,
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: MyColors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Image(image: AssetImage(hotelBookingController.ongoingData[index][0],),height: 86,width: 86,),
                          SizedBox(width: 13,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyText(text: hotelBookingController.ongoingData[index][1], fontWeight: FontWeight.w700, fontSize: 17, color: MyColors.black),
                              SizedBox(height: 8,),
                              MyText(text: hotelBookingController.ongoingData[index][1], fontWeight: FontWeight.w400, fontSize: 11, color: MyColors.darkGreyTwo),
                              SizedBox(height: 8,),
                              Container(
                                height: 20,
                                width: 50,
                                decoration: BoxDecoration(
                                  color: MyColors.lightGreen,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Center(child: MyText(text: 'Paid', fontWeight: FontWeight.w400, fontSize: 8, color: MyColors.primary)),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 17,),
                      Divider(color: MyColors.greyFour,),
                      SizedBox(height: 17,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Button(height: 32,width: 137,text: 'Cancel Booking',bg: MyColors.white,borderSide: BorderSide(color: MyColors.primary),textStyle: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                            color: MyColors.primary,
                          ),onTapped: (){
                            Get.bottomSheet(Container(
                              height: 300,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: MyColors.white,
                                borderRadius: BorderRadius.circular(40),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SizedBox(height: 6,),
                                    Container(
                                      height: 2,
                                      width: 32,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(100),
                                        color: MyColors.greyThree,
                                      ),
                                    ),
                                    SizedBox(height: 20,),
                                    MyText(text: 'Cancel Booking', fontWeight: FontWeight.w700, fontSize: 20, color: Color(0xffF75555)),
                                    SizedBox(height: 20,),
                                    Divider(
                                      color: MyColors.greyFour,
                                    ),
                                    SizedBox(height: 20,),
                                    MyText(text: 'Are you sure you want to cancel your hotel booking?', fontWeight: FontWeight.w700, fontSize: 17, color: MyColors.black,textAlign: TextAlign.center,),
                                    SizedBox(height: 10,),
                                    MyText(text: 'Only 80% of the money you can refund from your payment according to our policy', fontWeight: FontWeight.w400, fontSize: 12, color: MyColors.black,textAlign: TextAlign.center,),
                                    SizedBox(height: 20,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Button(text: 'Cancel',bg: MyColors.lightGreen,textStyle: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 13,
                                          color: MyColors.primary,
                                        ),height: 50,width: 154,onTapped: (){
                                          Get.back();
                                        },),
                                        Button(text: 'Yes, Continue',textStyle: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 13,
                                          color: MyColors.white,
                                        ),height: 50,width: 154,onTapped: (){
                                          Get.toNamed('/CancelBooking');
                                        },)
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ));
                          },),
                          Button(text: 'View Ticket',height: 32,width: 137,textStyle: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                            color: MyColors.white,
                          ),onTapped: (){
                            Get.toNamed('/ViewTicket');
                          },),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },),
    );
  }
  Widget completed(){
    return SizedBox(
      height: 700,
      width: double.infinity,
      child: ListView.builder(
        primary:  false,
        padding: EdgeInsets.zero,
        itemCount: hotelBookingController.completed.length,
        itemBuilder: (context, index) {
          return  Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.5),
            child: Card(
              elevation: 0.2,
              color: MyColors.white,
              margin: EdgeInsets.zero,
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: MyColors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Image(image: AssetImage(hotelBookingController.completed[index][0],),height: 86,width: 86,),
                          SizedBox(width: 13,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyText(text: hotelBookingController.completed[index][1], fontWeight: FontWeight.w700, fontSize: 17, color: MyColors.black),
                              SizedBox(height: 8,),
                              MyText(text: hotelBookingController.completed[index][2], fontWeight: FontWeight.w400, fontSize: 11, color: MyColors.darkGreyTwo),
                              SizedBox(height: 8,),
                              Container(
                                height: 20,
                                width: 60,
                                decoration: BoxDecoration(
                                  color: MyColors.lightGreen,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Center(child: MyText(text: 'Completed', fontWeight: FontWeight.w400, fontSize: 8, color: MyColors.primary)),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 17,),
                      Divider(color: MyColors.greyFour,),
                      SizedBox(height: 17,),
                      Container(
                        height: 29,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: MyColors.lightGreen,
                        ),
                        child: Row(
                          children: [
                            SizedBox(width: 10,),
                            SvgPicture.asset('assets/images/my_hotel/Tick Square.svg'),
                            SizedBox(width: 5,),
                            MyText(text: 'Yeay, you have completed it!', fontWeight: FontWeight.w400, fontSize: 9, color: MyColors.primary),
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
    );
  }
  Widget canceled(){
    return SizedBox(
      height: 700,
      width: double.infinity,
      child: ListView.builder(
        itemCount: hotelBookingController.canceled.length,
        primary: false,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.5),
            child: Card(
              elevation: 0.2,
              color: MyColors.white,
              margin: EdgeInsets.zero,
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: MyColors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Image(image: AssetImage(hotelBookingController.canceled[index][0],),height: 86,width: 86,),
                          SizedBox(width: 13,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyText(text: hotelBookingController.canceled[index][1], fontWeight: FontWeight.w700, fontSize: 17, color: MyColors.black),
                              SizedBox(height: 8,),
                              MyText(text: hotelBookingController.canceled[index][2], fontWeight: FontWeight.w400, fontSize: 11, color: MyColors.darkGreyTwo),
                              SizedBox(height: 8,),
                              Container(
                                height: 20,
                                width: 101,
                                decoration: BoxDecoration(
                                  color: Color(0xfffddddd),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Center(child: MyText(text: 'Canceled & Refunded', fontWeight: FontWeight.w400, fontSize: 8, color: Color(0xffF75555))),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 17,),
                      Divider(color: MyColors.greyFour,),
                      SizedBox(height: 17,),
                      Container(
                        height: 29,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Color(0xfffddddd),
                        ),
                        child: Row(
                          children: [
                            SizedBox(width: 10,),
                            SvgPicture.asset('assets/images/my_hotel/Info Circle.svg'),
                            SizedBox(width: 5,),
                            MyText(text: 'You canceled this hotel booking', fontWeight: FontWeight.w400, fontSize: 9, color: Color(0xffF75555)),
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
    );
  }
}
