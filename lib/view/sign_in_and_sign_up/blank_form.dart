import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/blank_form_controller.dart';
import 'package:helia/ui_helper/custom_back_arrow_button.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_text.dart';
import 'package:helia/ui_helper/custom_textfield.dart';

class BlankForm extends StatefulWidget {
  const BlankForm({super.key});

  @override
  State<BlankForm> createState() => _BlankFormState();
}

class _BlankFormState extends State<BlankForm> {
  final BlankFormController blankFormController = Get.put(
    BlankFormController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              SizedBox(height: 68),
              Row(
                children: [
                  BackArrowButton(),
                  SizedBox(width: 10),
                  MyText(
                    text: 'Fill Your Profile',
                    fontWeight: FontWeight.w400,
                    fontSize: 24,
                    color: MyColors.black,
                  ),
                ],
              ),
              SizedBox(height: 20),
              Stack(
                children: [
                  Obx(
                    () => CircleAvatar(
                      radius: 60,
                      backgroundColor: MyColors.white,
                      backgroundImage: blankFormController.image.isNotEmpty
                          ? FileImage(
                              File(blankFormController.image.toString()),
                            )
                          : AssetImage('assets/images/sign_in/Ellipse.png'),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 90, left: 90),
                    child: SizedBox(
                      height: 27,
                      width: 27,
                      child: InkWell(
                        onTap: () {
                          blankFormController.getImage();
                        },
                        borderRadius: BorderRadius.circular(4),
                        child: SvgPicture.asset(
                          'assets/images/sign_in/Edit Square.svg',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              InputField(
                controller: blankFormController.controller.value,
                hintText: 'Full Name',
                enable: false,
                onEditingComplete: () {
                  FocusScope.of(context).nextFocus();
                },
              ),
              SizedBox(height: 12),
              InputField(
                controller: blankFormController.controllerTwo.value,
                hintText: 'Nickname',
                enable: false,
                onEditingComplete: () {
                  FocusScope.of(context).nextFocus();
                },
              ),
              SizedBox(height: 12),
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
                          blankFormController.date.value,
                          style: blankFormController.genderTextStyle.value,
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
                          blankFormController.date.value =
                              "${dateTime!.month.toString()}/${dateTime!.day.toString()}/${dateTime!.year.toString()}";
                          blankFormController.genderTextStyle.value = TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: MyColors.black,
                          );
                        },
                        child: SvgPicture.asset(
                          'assets/images/sign_in/Group (3).svg',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12),
              InputField(
                controller: blankFormController.controllerThree.value,
                enable: false,
                onEditingComplete: () {
                  FocusScope.of(context).nextFocus();
                },
                hintText: 'Email',
                suffixIcon: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset('assets/images/sign_in/Message (4).svg'),
                  ],
                ),
              ),
              SizedBox(height: 12),
              InputField(
                controller: blankFormController.controllerFour.value,
                keyboardType: TextInputType.number,
                onEditingComplete: () {
                  FocusScope.of(context).nextFocus();
                },
                enable: false,
                hintText: 'Phone Number',
                prefixIcon: SizedBox(
                  width: 60,
                  child: Row(
                    children: [
                      SizedBox(width: 12),
                      SvgPicture.asset('assets/images/sign_in/Mask Group.svg'),
                      Icon(Icons.keyboard_arrow_down, color: MyColors.darkGrey),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12),
              DropdownMenu(
                controller: blankFormController.controllerFive.value,
                hintText: 'Gender',
                trailingIcon: SvgPicture.asset(
                  'assets/images/sign_in/Arrow - Down 2.svg',
                ),
                textStyle: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: MyColors.black,
                ),
                textInputAction: TextInputAction.search,
                inputDecorationTheme: InputDecorationTheme(
                  hintStyle: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: MyColors.darkGrey,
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
              SizedBox(height: 40),
              Obx(() {
                return Button(
                  text: 'Continue',
                  onTapped: () {
                    if (blankFormController.image.isNotEmpty && blankFormController.controller.value.text.isNotEmpty && blankFormController.controllerTwo.value.text.isNotEmpty && blankFormController.controllerThree.value.text.isNotEmpty && blankFormController.controllerFour.value.text.isNotEmpty && blankFormController.controllerFive.value.text.isNotEmpty && blankFormController.date.value != 'Date of Birth') {
                      Get.toNamed('/BottomNavigators');
                    } else {
                      Get.snackbar('', 'Please Fill you Form');
                    }
                  },
                  bg: blankFormController.image.isNotEmpty && blankFormController.controller.value.text.isNotEmpty && blankFormController.controllerTwo.value.text.isNotEmpty && blankFormController.controllerThree.value.text.isNotEmpty && blankFormController.controllerFour.value.text.isNotEmpty && blankFormController.controllerFive.value.text.isNotEmpty && blankFormController.date.value != 'Date of Birth'
                      ? MyColors.primary
                      : MyColors.darkGreen,
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
