import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/security_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';

import '../../ui_helper/custom_text.dart';

class Security extends StatefulWidget {
  const Security({super.key});

  @override
  State<Security> createState() => _SecurityState();
}

class _SecurityState extends State<Security> {
  
  final SecurityController securityController = Get.put(SecurityController());
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 66,),
            Row(
              children: [
                BackButton(),
                SizedBox(width: 13,),
                MyText(text: 'Security', fontWeight: FontWeight.w700, fontSize: 20, color: MyColors.black),
              ],
            ),
            SizedBox(height: 20,),
            SizedBox(
              height: 180,
              width: double.infinity,
              child: ListView.builder(
                itemCount: securityController.data.length,
                itemBuilder: (context, index) {
                return  Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyText(text: securityController.data[index], fontWeight: FontWeight.w600, fontSize: 15, color: MyColors.black),
                    Obx(() => Transform.scale(
                      scale: 0.7,
                      child: Switch(
                          activeColor: MyColors.white,
                          activeTrackColor: MyColors.primary,
                          inactiveTrackColor: MyColors.greyFour,
                          inactiveThumbColor: MyColors.white,
                          trackOutlineColor: WidgetStatePropertyAll(Colors.transparent),
                          value: securityController.values[index], onChanged: (value){
                        securityController.getValue(index);
                      }),
                    ),),
                  ],
                );
              },),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(text: 'Google Authenticator', fontWeight: FontWeight.w600, fontSize: 15, color: MyColors.black),
                IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios,color: MyColors.primary,size: 17,))
              ],
            ),
            SizedBox(height: 31,),
            Button(text: 'Change Password',bg: MyColors.lightGreen,textStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: MyColors.primary,
            ),onTapped: (){},),
          ],
        ),
      ),
    );
  }
}
