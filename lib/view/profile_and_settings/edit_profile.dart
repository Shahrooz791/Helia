import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/edit_profile_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_textfield.dart';

import '../../ui_helper/custom_text.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {

  final EditProfileController editProfileController = Get.put(EditProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 66,),
              Row(
                children: [
                  BackButton(),
                  SizedBox(width: 13,),
                  MyText(text: 'Edit Profile', fontWeight: FontWeight.w700, fontSize: 20, color: MyColors.black),
                ],
              ),
              SizedBox(height: 20,),
              InputField(hintText: '',controller: editProfileController.controller,),
              SizedBox(height: 20,),
              InputField(hintText: '',controller: editProfileController.controllerTwo,),
              SizedBox(height: 20,),
              Container(
                height: 56,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: MyColors.grey,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 17),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Obx(
                            () => Text(
                              editProfileController.date.value,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: MyColors.black,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () async {
                          DateTime? dateTime = await showDatePicker(
                            initialDate: DateTime.now(),
                            context: context,
                            firstDate: DateTime(200),
                            lastDate: DateTime(2036),
                          );
                          editProfileController.date.value =
                          "${dateTime!.month.toString()}/${dateTime!.day.toString()}/${dateTime!.year.toString()}";
                        },
                        child: SvgPicture.asset(
                          'assets/images/sign_in/Group (3).svg',
                          color: MyColors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20,),
              InputField(hintText: '',controller: editProfileController.controllerThree,suffixIcon: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset('assets/images/sign_in/Message (4).svg',color: MyColors.black,),
                ],
              ),),
              SizedBox(height: 20,),
              DropdownMenu(
                hintText: 'United States',
                trailingIcon: SvgPicture.asset(
                  'assets/images/sign_in/Arrow - Down 2.svg',
                  color: MyColors.black,
                ),
                textStyle: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: MyColors.black,
                ),
                textInputAction: TextInputAction.search,
                inputDecorationTheme: InputDecorationTheme(
                  hintStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: MyColors.black,
                  ),
                  filled: true,
                  fillColor: MyColors.grey,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                menuStyle: MenuStyle(
                  backgroundColor: WidgetStatePropertyAll(MyColors.white),
                  alignment: Alignment.center,
                  maximumSize: WidgetStatePropertyAll(
                    Size(double.infinity, 250),
                  ),
                  minimumSize: WidgetStatePropertyAll(
                    Size(double.infinity, 250),
                  ),
                ),
                width: double.infinity,
                dropdownMenuEntries: [
                  DropdownMenuEntry(value: 3, label: 'United States'),
                  DropdownMenuEntry(value: 3, label: 'Pakistan'),
                  DropdownMenuEntry(value: 3, label: 'India'),
                ],
              ),
              SizedBox(height: 20,),
              InputField(
                hintText: '',controller: editProfileController.controllerFour,
                prefixIcon: InkWell(
                  onTap: () {
                    showCountryPicker(
                      context: context,
                      onSelect: (Country country) {
                        editProfileController.selectedFlag.value = country.flagEmoji;
                        editProfileController.selectedCode.value = "+${country.phoneCode}";
                      },
                    );
                  },
                  child: Obx(() {
                    return SizedBox(
                      width: 80,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(width: 8),
                          if (editProfileController.selectedFlag.value.isEmpty)
                            SvgPicture.asset('assets/images/sign_in/Mask Group.svg'),
                          if (editProfileController.selectedFlag.value.isNotEmpty)
                            Text(
                              editProfileController.selectedFlag.value,
                              style: TextStyle(fontSize: 22),
                            ),

                          SizedBox(width: 5),
                          if (editProfileController.selectedFlag.value.isEmpty)
                            Icon(
                              Icons.keyboard_arrow_down,
                              color: MyColors.darkGrey,
                            ),
                          if (editProfileController.selectedFlag.value.isNotEmpty)
                            Text(
                              editProfileController.selectedCode.value,
                              style: TextStyle(
                                fontSize: 14,
                                color: MyColors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                        ],
                      ),
                    );
                  }),
                ),

              ),
              SizedBox(height: 20,),
              DropdownMenu(
                hintText: 'Male',
                trailingIcon: SvgPicture.asset(
                  'assets/images/sign_in/Arrow - Down 2.svg',
                  color: MyColors.black,
                ),
                textStyle: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: MyColors.black,
                ),
                textInputAction: TextInputAction.search,
                inputDecorationTheme: InputDecorationTheme(
                  hintStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: MyColors.black,
                  ),
                  filled: true,
                  fillColor: MyColors.grey,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                menuStyle: MenuStyle(
                  backgroundColor: WidgetStatePropertyAll(MyColors.white),
                  alignment: Alignment.center,
                  maximumSize: WidgetStatePropertyAll(
                    Size(double.infinity, 250),
                  ),
                  minimumSize: WidgetStatePropertyAll(
                    Size(double.infinity, 250),
                  ),
                ),
                width: double.infinity,
                dropdownMenuEntries: [
                  DropdownMenuEntry(value: 3, label: 'Male'),
                  DropdownMenuEntry(value: 3, label: 'Female'),
                  DropdownMenuEntry(value: 3, label: 'Others'),
                ],
              ),
              SizedBox(height: 90,),
              Button(text: 'Update',onTapped: (){
                Get.back();
              },),
            ],
          ),
        ),
      ),
    );
  }
}
