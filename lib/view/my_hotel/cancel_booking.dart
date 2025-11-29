import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/payment_choosed_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_text.dart';

class CancelBooking extends StatefulWidget {
  const CancelBooking({super.key});

  @override
  State<CancelBooking> createState() => _CancelBookingState();
}

class _CancelBookingState extends State<CancelBooking> {

  final PaymentChoosedController paymentChoosedController = Get.put(PaymentChoosedController());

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
                MyText(text: 'Cancel Hotel Booking', fontWeight: FontWeight.w700, fontSize: 20, color: MyColors.black),
              ],
            ),
            SizedBox(height: 20,),
            MyText(text: 'Please select a payment refund method (only 80% will be refunded).', fontWeight: FontWeight.w400, fontSize: 15, color: MyColors.black),
            SizedBox(height: 23,),
            SizedBox(
              height: 450,
              width: double.infinity,
              child: ListView.builder(
                itemCount: paymentChoosedController.image.length,
                primary: true,
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 11.5),
                    child: Card(
                      margin: EdgeInsets.zero,
                      elevation: 0.2,
                      color: MyColors.white,
                      child: InkWell(
                        onTap: () {
                          paymentChoosedController.select.value = index;
                        },
                        borderRadius: BorderRadius.circular(15),
                        child: Container(
                          height: 69,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    SizedBox(width: 20),
                                    index == 3
                                        ? Image(
                                      image: AssetImage(
                                        paymentChoosedController
                                            .image[3],
                                      ),
                                      height: 28,
                                      width: 28,
                                    )
                                        : SvgPicture.asset(
                                      paymentChoosedController.image[index],
                                      height: 27,
                                      width: 27,
                                    ),
                                    SizedBox(width: 10),
                                    MyText(
                                      text:
                                      paymentChoosedController.text[index],
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15,
                                      color: MyColors.black,
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Obx(
                                          () => Radio(
                                        value:
                                        paymentChoosedController.select ==
                                            index
                                            ? false
                                            : true,
                                        groupValue: false,
                                        onChanged: null,
                                        hoverColor: Colors.yellow,
                                        fillColor: WidgetStatePropertyAll(
                                          MyColors.primary,
                                        ),
                                        activeColor: MyColors.primary,
                                      ),
                                    ),
                                    SizedBox(width: 27),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 40,),
            Row(
              children: [
                Spacer(),
                MyText(text: 'Paid: \$479.5', fontWeight: FontWeight.w400, fontSize: 15, color: MyColors.black),
                SizedBox(width: 13,),
                MyText(text: 'Refund: \$383.8', fontWeight: FontWeight.w700, fontSize: 15, color: MyColors.black),
                Spacer(),
              ],
            ),
            SizedBox(height: 17,),
            Button(text: 'Confirm Cancellation',onTapped: (){
              Get.dialog(Center(
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    height: 431,
                    width: 285,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: MyColors.white,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 26),
                      child: Column(
                        children: [
                          SizedBox(height: 34,),
                          Image(image: AssetImage('assets/images/my_hotel/Group.png'),height: 155,width: 155,),
                          SizedBox(height: 26,),
                          MyText(text: 'Successful!', fontWeight: FontWeight.w700, fontSize: 20, color: MyColors.primary),
                          SizedBox(height: 13,),
                          MyText(text: 'You have successfully canceled your order. 80% funds will be returned to your account', fontWeight: FontWeight.w400, fontSize: 15, color: MyColors.black,textAlign: TextAlign.center,),
                          SizedBox(height: 27,),
                          Button(text: 'OK',height: 50,onTapped: (){
                            Get.toNamed('/HotelBooking');
                          },),
                        ],
                      ),
                    ),
                  ),
                ),
              ));
            },),
          ],
        ),
      ),
    );
  }
}
