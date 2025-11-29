import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/name_of_reservation_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_text.dart';
import 'package:helia/ui_helper/custom_textfield.dart';
import 'package:country_picker/country_picker.dart';

class NameOfReservation extends StatefulWidget {
  const NameOfReservation({super.key});

  @override
  State<NameOfReservation> createState() => _NameOfReservationState();
}

class _NameOfReservationState extends State<NameOfReservation> {
  final NameOfReservationController nameOfReservationController = Get.put(
    NameOfReservationController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: SingleChildScrollView(
        child: Padding(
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
                    text: 'Name of Reservation',
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                    color: MyColors.black,
                  ),
                ],
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 35,
                width: double.infinity,
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  primary: false,
                  itemCount: nameOfReservationController.about.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Obx(
                      () => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: SizedBox(
                          width: 101,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.zero,
                              backgroundColor:
                                  nameOfReservationController.select == index
                                  ? MyColors.primary
                                  : MyColors.white,
                              side: nameOfReservationController.select == index
                                  ? BorderSide.none
                                  : BorderSide(color: MyColors.primary, width: 2),
                            ),
                            onPressed: () {
                              nameOfReservationController.select.value = index;
                            },
                            child: MyText(
                              text: nameOfReservationController.about[index],
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              color: nameOfReservationController.select == index
                                  ? MyColors.white
                                  : MyColors.primary,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              InputField(hintText: 'Full Name',controller: nameOfReservationController.controllerOne ,),
              SizedBox(height: 20),
              InputField(hintText: 'Nickname',controller: nameOfReservationController.controllerTwo),
              SizedBox(height: 20),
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
                          nameOfReservationController.date.value,
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color:
                                nameOfReservationController.date ==
                                    'Date of Birth'
                                ? MyColors.darkGrey
                                : MyColors.black,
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
                          nameOfReservationController.date.value =
                              "${dateTime!.month.toString()}/${dateTime!.day.toString()}/${dateTime!.year.toString()}";
                        },
                        child: SvgPicture.asset(
                          'assets/images/hotel_detail/Calendar.svg',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              InputField(
                hintText: 'Email',controller: nameOfReservationController.controllerThree,
                suffixIcon: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset('assets/images/hotel_detail/Message.svg'),
                  ],
                ),
              ),
              SizedBox(height: 20),
              InputField(
                hintText: 'Phone Number',controller: nameOfReservationController.controllerFour,
                prefixIcon: InkWell(
                  onTap: () {
                    showCountryPicker(
                      context: context,
                      onSelect: (Country country) {
                        nameOfReservationController.selectedFlag.value = country.flagEmoji;
                        nameOfReservationController.selectedCode.value = "+${country.phoneCode}";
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
                          if (nameOfReservationController.selectedFlag.value.isEmpty)
                            SvgPicture.asset('assets/images/sign_in/Mask Group.svg'),
                          if (nameOfReservationController.selectedFlag.value.isNotEmpty)
                            Text(
                              nameOfReservationController.selectedFlag.value,
                              style: TextStyle(fontSize: 22),
                            ),

                          SizedBox(width: 5),
                          if (nameOfReservationController.selectedFlag.value.isEmpty)
                            Icon(
                              Icons.keyboard_arrow_down,
                              color: MyColors.darkGrey,
                            ),
                          if (nameOfReservationController.selectedFlag.value.isNotEmpty)
                            Text(
                              nameOfReservationController.selectedCode.value,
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
              SizedBox(height: 190,),
              Button(text: 'Continue',height: 47,onTapped: (){
                if(
                nameOfReservationController.controllerOne.text.isNotEmpty &&  nameOfReservationController.controllerTwo.text.isNotEmpty && nameOfReservationController.controllerThree.text.isNotEmpty &&nameOfReservationController.controllerFour.text.isNotEmpty && nameOfReservationController.date != 'Date of Birth'
                ){
                  Get.toNamed('/Payment');
                }else{
                  Get.snackbar('', 'Please fill form');
                }
              },),
            ],
          ),
        ),
      ),
    );
  }
}
