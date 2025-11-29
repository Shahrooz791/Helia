import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/profile_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:image_picker/image_picker.dart';

import '../../ui_helper/custom_text.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {

  final ProfileController profileController = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 63,),
              Row(
                children: [
                  SvgPicture.asset('assets/images/my_hotel/Type=Logo Default, Component=Logo.svg',height: 27,width: 27,),
                  SizedBox(width: 13,),
                  MyText(text: 'Profile', fontWeight: FontWeight.w700, fontSize: 20, color: MyColors.black),
                  Spacer(),
                  SvgPicture.asset('assets/images/profile_and_settings/Auto Layout Horizontal.svg',height: 24,width: 24,),
                ],
              ),
              SizedBox(height: 28,),
              Stack(
                children: [
                      Obx(() {
                        return SizedBox(
                          height: 103,
                          width: 100,
                          child: CircleAvatar(
                            backgroundImage: profileController.image.value != null
                                ? FileImage(profileController.image.value!)
                                : const AssetImage('assets/images/profile_and_settings/Ellipse.png'),
                          ),
                        );
                      }),
                  Padding(
                    padding: const EdgeInsets.only(top: 77,left: 77),
                    child: InkWell(
                        onTap: (){
                          profileController.getImage();
                        },
                        child: SvgPicture.asset('assets/images/profile_and_settings/Edit Square.svg',height: 25,width: 25,)),
                  ),
                ],
              ),
              SizedBox(height: 10,),
              MyText(text: 'Daniel Austin', fontWeight: FontWeight.w700, fontSize: 20, color: context.theme.primaryColor),
              SizedBox(height: 6,),
              MyText(text: 'daniel_austin@yourdomain.com', fontWeight: FontWeight.w600, fontSize: 11, color: MyColors.black),
              SizedBox(height: 20,),
              Divider(
                color: MyColors.greyFour,
              ),
              SizedBox(height: 20,),
              SizedBox(
                width: double.infinity,
                height: 240,
                child: ListView.builder(
                  itemCount: profileController.data.length,
                  primary: false,
                  physics: NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 13.5),
                    child: InkWell(
                      onTap: (){
                        if(index == 0){
                          Get.toNamed('/EditProfile');
                        }else if(index == 2){
                          Get.toNamed('/SettingNotification');
                        }else if(index == 3){
                          Get.toNamed('/Security');
                        }
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SvgPicture.asset(profileController.data[index][0],height: 24,width: 23,),
                          SizedBox(width: 16,),
                          MyText(text: profileController.data[index][1], fontWeight: FontWeight.w600, fontSize: 15, color: MyColors.greySix),
                        ],
                      ),
                    ),
                  );
                },),
              ),
              SizedBox(height: 10,),
              InkWell(
                onTap: (){
                  profileController.theme.value = !profileController.theme.value;
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SvgPicture.asset('assets/images/profile_and_settings/Show.svg',height: 24,width: 23,),
                    SizedBox(width: 16,),
                    MyText(text: 'Dark Theme', fontWeight: FontWeight.w600, fontSize: 15, color: MyColors.greySix),
                    Spacer(),
                    Obx(() => Transform.scale(
                        scale: 0.7,
                        child: Switch(
                            activeColor: MyColors.white,
                            activeTrackColor: MyColors.primary,
                            inactiveTrackColor: MyColors.greyFour,
                            inactiveThumbColor: MyColors.white,
                            trackOutlineColor: WidgetStatePropertyAll(Colors.transparent),
                            value: profileController.theme.value, onChanged: (value){
                          profileController.theme.value = value;
                        })),),
                  ],
                ),
              ),
              SizedBox(height: 10,),
              InkWell(
                onTap: (){
                  Get.bottomSheet(Container(
                    height: 295,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: MyColors.white,
                      borderRadius: BorderRadius.circular(40),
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
                              color: MyColors.greyThree,
                              borderRadius: BorderRadius.circular(100),
                            ),
                          ),
                          SizedBox(height: 20,),
                          MyText(text: 'Logout', fontWeight: FontWeight.w700, fontSize: 20, color: Color(0xffF75555)),
                          SizedBox(height: 20,),
                          Divider(
                            color: MyColors.greyFour,
                          ),
                          SizedBox(height: 20,),
                          MyText(text: 'Are you sure you want to log out?', fontWeight: FontWeight.w700, fontSize: 20, color: MyColors.black),
                          SizedBox(height: 20,),
                          Button(text: 'Yes, Logout',onTapped: (){
                            Get.toNamed('/SignIn');
                          },),
                          SizedBox(height: 10,),
                          Button(text: 'Cancel',textStyle: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            color: MyColors.primary,
                          ),bg: MyColors.lightGreen,onTapped: (){
                            Get.back();
                          },),
                        ],
                      ),
                    ),
                  ));
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SvgPicture.asset('assets/images/profile_and_settings/Logout.svg',height: 24,width: 23,),
                    SizedBox(width: 16,),
                    MyText(text: 'Logout', fontWeight: FontWeight.w600, fontSize: 15, color: Color(0xffF75555)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
