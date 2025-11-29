import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:helia/ui_helper/custom_colors.dart';

import '../../ui_helper/custom_text.dart';

class Location extends StatefulWidget {
  const Location({super.key});

  @override
  State<Location> createState() => _LocationState();
}

class _LocationState extends State<Location> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.greySix,
      body: Stack(
        children: [
          Align(
              alignment: Alignment.bottomCenter,
              child: Image(image: AssetImage('assets/images/hotel_detail/Image (1).png'))),
          Container(
            height: 107,
            width: double.infinity,
            color: MyColors.white,
            child: Padding(
              padding: const EdgeInsets.only(left: 20,right: 20,bottom: 14,top: 66),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      BackButton(style: ButtonStyle(padding: WidgetStatePropertyAll(EdgeInsets.zero)),),
                      SizedBox(width: 13,),
                      MyText(text: 'Hotel Location', fontWeight: FontWeight.w700, fontSize: 20, color: MyColors.black),
                    ],
                  ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Center(child: SvgPicture.asset('assets/images/hotel_detail/Location (1).svg',height: 51,width: 50,)),
          ),
        ],
      ),
    );
  }
}
