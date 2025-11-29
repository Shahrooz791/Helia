import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/setting_notification_controller.dart';
import 'package:helia/ui_helper/custom_colors.dart';

import '../../ui_helper/custom_text.dart';

class SettingNotification extends StatefulWidget {
  const SettingNotification({super.key});

  @override
  State<SettingNotification> createState() => _SettingNotificationState();
}

class _SettingNotificationState extends State<SettingNotification> {

  final SettingNotificationController settingNotificationController = Get.put(SettingNotificationController());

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
                MyText(text: 'Notification', fontWeight: FontWeight.w700, fontSize: 20, color: MyColors.black),
              ],
            ),
            SizedBox(height: 20,),
            SizedBox(
              width: double.infinity,
              height: 350,
              child: ListView.builder(
                itemCount: settingNotificationController.notData.length,
                padding: EdgeInsets.zero,
                primary: false,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyText(text: settingNotificationController.notData[index], fontWeight: FontWeight.w600, fontSize: 15, color: MyColors.black),
                    Obx(() => Transform.scale(
                      scale: 0.7,
                      child: Switch(
                          activeColor: MyColors.white,
                          activeTrackColor: MyColors.primary,
                          inactiveTrackColor: MyColors.greyFour,
                          inactiveThumbColor: MyColors.white,
                          trackOutlineColor: WidgetStatePropertyAll(Colors.transparent),
                          value: settingNotificationController.check[index], onChanged: (value){
                        settingNotificationController.getValue(index);
                      }),
                    ),),
                  ],
                );
              },),
            ),
          ],
        ),
      ),
    );
  }
}
