import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:helia/ui_helper/custom_back_arrow_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_text.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              SizedBox(height: 68,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      BackArrowButton(),
                      MyText(text: 'Notification', fontWeight: FontWeight.w700, fontSize: 22, color: MyColors.black),
                    ],
                  ),
                  SvgPicture.asset('assets/images/home/Auto Layout Horizontal.svg'),
                ],
              ),
              SizedBox(height: 10,),
              Align(
                  alignment: Alignment.centerLeft,
                  child: MyText(text: 'Today', fontWeight: FontWeight.w700, fontSize: 18, color: MyColors.black)),
              SizedBox(height: 10,),
              not('assets/images/home/Group.svg', 'Payment Successful!', 'Laluna Hotel booking was successful!'),
              not('assets/images/home/Group (1).svg', 'E-Wallet Connected', 'E-Wallet has been connected to Helia'),
              SizedBox(height: 10,),
              Align(
                  alignment: Alignment.centerLeft,
                  child: MyText(text: 'Yesterday', fontWeight: FontWeight.w700, fontSize: 18, color: MyColors.black)),
              SizedBox(height: 10,),
              not('assets/images/home/Group (2).svg', 'Hotel Booking Canceled', 'You have canceled your hotel booking'),
              not('assets/images/home/Group (3).svg', '2 step verification successful', 'Laluna Hotel booking was successful!'),
              SizedBox(height: 10,),
              Align(
                  alignment: Alignment.centerLeft,
                  child: MyText(text: 'December 11, 2024', fontWeight: FontWeight.w700, fontSize: 18, color: MyColors.black)),
              SizedBox(height: 10,),
              not('assets/images/home/Group.svg', 'Verification Successful', 'Account verification complete'),
            ],
          ),
        ),
      ),
    );
  }
  Widget not(String image, String topText,String bottomText){
    return Card(
      color: MyColors.white,
      elevation:  0.2,
      shadowColor: Colors.white60,
      child: InkWell(
        onTap: (){},
        hoverColor: Colors.yellowAccent,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 110,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              SizedBox(width: 5,),
              SizedBox(
                  height: 75,
                  width: 75,
                  child: SvgPicture.asset(image)),
              SizedBox(width: 8,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyText(text: topText, fontWeight: FontWeight.w700, fontSize: 15, color: MyColors.black),
                  SizedBox(height: 5,),
                  MyText(text: bottomText, fontWeight: FontWeight.w500, fontSize: 12, color: MyColors.darkGreyTwo),
                ],
              ),
              SizedBox(width: 9,),
            ],
          ),
        ),
      ),
    );
  }
}
