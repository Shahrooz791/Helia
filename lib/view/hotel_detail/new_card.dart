import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_textfield.dart';

import '../../ui_helper/custom_text.dart';

class NewCard extends StatefulWidget {
  const NewCard({super.key});

  @override
  State<NewCard> createState() => _NewCardState();
}

class _NewCardState extends State<NewCard> {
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
                  text: 'New Card',
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                  color: MyColors.black,
                ),
              ],
            ),
            SizedBox(height: 20),
            Container(
              height: 207,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    colors: [
                  Color(0xff39E180),
                  MyColors.primary,
                ]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 92),
                    child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.only(bottomLeft: Radius.circular(16)),
                        child: SvgPicture.asset('assets/images/hotel_detail/Vector.svg')),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 88,left: 40),
                    child: SvgPicture.asset('assets/images/hotel_detail/Vector (1).svg'),
                  ),
                  Align(
                      alignment: Alignment.bottomLeft,
                      child: SvgPicture.asset('assets/images/hotel_detail/Vector (2).svg',height: 140,)),
                  Padding(
                    padding: const EdgeInsets.only(left: 44,right: 21),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 26,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MyText(text: 'Mocard', fontWeight: FontWeight.w600, fontSize: 13, color: MyColors.white),
                            SvgPicture.asset('assets/images/hotel_detail/Exclude.svg',height: 15,width: 55,),
                          ],
                        ),
                        SizedBox(height: 44,),
                        Text('•••• •••• •••• •••• ••••',style: TextStyle(fontSize: 22,fontWeight: FontWeight.w600,color: MyColors.white,letterSpacing: 1),),
                        SizedBox(height: 44,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                MyText(text: 'Card Holder name', fontWeight: FontWeight.w400, fontSize: 8, color: MyColors.white),
                                Text('••••••••••••',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: MyColors.white,letterSpacing: 1),),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                MyText(text: 'Expiry date', fontWeight: FontWeight.w400, fontSize: 8, color: MyColors.white),
                                Text('••••••••',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: MyColors.white,letterSpacing: 1),),
                              ],
                            ),
                            SvgPicture.asset('assets/images/hotel_detail/Group (1).svg',height: 31,width: 48,),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 23),
            InputField(hintText: 'Name'),
            SizedBox(height: 23),
            InputField(hintText: 'Card Number'),
            SizedBox(height: 23),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                    width: 154,
                    child: InputField(hintText: '')),
                SizedBox(
                    width: 154,
                    child: InputField(hintText: '')),
              ],
            ),
            SizedBox(height: 160),
            Button(text: 'Add New Card',onTapped: (){
              Get.toNamed('/PaymentChoosed');
            },),
          ],
        ),
      ),
    );
  }
}
