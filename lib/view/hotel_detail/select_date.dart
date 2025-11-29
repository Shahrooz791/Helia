import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/select_date_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import '../../ui_helper/custom_text.dart';
import 'package:intl/intl.dart';

class SelectDate extends StatefulWidget {
  const SelectDate({super.key});

  @override
  State<SelectDate> createState() => _SelectDateState();
}

class _SelectDateState extends State<SelectDate> {


  final SelectDateController selectDateController = Get.put(SelectDateController());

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
                  text: 'Select Date',
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                  color: MyColors.black,
                ),
              ],
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 266,
              width: double.infinity,
              child: SfDateRangePicker(
                backgroundColor: Color(0xffF6FFFA),
                enableMultiView: false,
                enablePastDates: false,
                allowViewNavigation: false,
                headerStyle: DateRangePickerHeaderStyle(
                  backgroundColor: Color(0xffF6FFFA),
                  textStyle: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: MyColors.black,
                  ),
                ),
                endRangeSelectionColor: MyColors.primary,
                selectionColor: MyColors.primary,
                showTodayButton: false,
                selectionMode: DateRangePickerSelectionMode.multiRange,
                startRangeSelectionColor: MyColors.primary,
                selectionShape: DateRangePickerSelectionShape.circle,
                rangeSelectionColor:  Color(0xffA3E2BE),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(text: 'Check in', fontWeight: FontWeight.w700, fontSize: 15, color: MyColors.black),
                    SizedBox(height: 10),
                    Container(
                      height: 48,
                      width: 134,
                      decoration: BoxDecoration(
                       color: MyColors.grey,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Obx(() => MyText(text: selectDateController.date.value, fontWeight: FontWeight.w600, fontSize: 11, color: MyColors.black),),
                            InkWell(
                                onTap: ()async{
                                 DateTime? dateTime = await showDatePicker(context: context, firstDate: DateTime(2000), lastDate: DateTime(2027),initialDate: DateTime.now());
                                 selectDateController.date.value = DateFormat("MMM d").format(dateTime!);
                                },
                                child: SvgPicture.asset('assets/images/hotel_detail/Calendar.svg',height: 17,width: 16,)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 40),
                  child: SvgPicture.asset('assets/images/hotel_detail/Arrow - Right.svg'),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(text: 'Check out', fontWeight: FontWeight.w700, fontSize: 15, color: MyColors.black),
                    SizedBox(height: 10),
                    Container(
                      height: 48,
                      width: 134,
                      decoration: BoxDecoration(
                        color: MyColors.grey,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Obx(() => MyText(text: selectDateController.dateTwo.value, fontWeight: FontWeight.w600, fontSize: 11, color: MyColors.black),),
                            InkWell(
                                onTap: ()async{
                                  DateTime? dateTime = await showDatePicker(context: context, firstDate: DateTime(2000), lastDate: DateTime(2027),initialDate: DateTime.now());
                                  selectDateController.dateTwo.value = DateFormat("MMM d").format(dateTime!);
                                },
                                child: SvgPicture.asset('assets/images/hotel_detail/Calendar.svg',height: 17,width: 16,)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),
            Align(
                alignment: Alignment.centerLeft,
                child: MyText(text: 'Guest', fontWeight: FontWeight.w700, fontSize: 15, color: MyColors.black)),
            SizedBox(height: 13),
            Container(
              height: 65,
              width: double.infinity,
              decoration: BoxDecoration(
                color: MyColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.fromBorderSide(BorderSide(color: MyColors.greyFour)),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 69),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: (){
                        selectDateController.guest--;
                      },
                      child: Container(
                        height: double.infinity,
                        width: 43,
                        decoration: BoxDecoration(
                          color: MyColors.lightGreen,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 13),
                          child: Icon(Icons.minimize,color: MyColors.primary,),
                        ),
                      ),
                    ),
                    Obx(() => MyText(text: '${selectDateController.guest}', fontWeight: FontWeight.w700, fontSize: 20, color: MyColors.black),),
                    InkWell(
                      onTap: (){
                        selectDateController.guest++;
                      },
                      child: Container(
                        height: double.infinity,
                        width: 43,
                        decoration: BoxDecoration(
                          color: MyColors.lightGreen,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(FontAwesomeIcons.plus,color: MyColors.primary,size: 16,),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 70),
            MyText(text: 'Total: \$435', fontWeight: FontWeight.w700, fontSize: 17, color: MyColors.black),
            SizedBox(height: 17,),
            Button(text: 'Continue',height: 47,onTapped: (){
              Get.toNamed('/NameOfReservation');
            },),
          ],
        ),
      ),
    );
  }
}
