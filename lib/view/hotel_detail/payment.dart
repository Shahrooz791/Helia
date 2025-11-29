import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/payment_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';

import '../../ui_helper/custom_text.dart';

class Payment extends StatefulWidget {
  const Payment({super.key});

  @override
  State<Payment> createState() => _PaymentState();
}

class _PaymentState extends State<Payment> {

  final PaymentController paymentController = Get.put(PaymentController());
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    BackButton(),
                    SizedBox(width: 13),
                    MyText(
                      text: 'Payment',
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                      color: MyColors.black,
                    ),
                  ],
                ),
                SvgPicture.asset('assets/images/hotel_detail/Auto Layout Horizontal (1).svg',height: 24,width: 24,),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(text: 'Payment Methods', fontWeight: FontWeight.w700, fontSize: 15, color: MyColors.black),
                InkWell(
                    onTap: (){
                      Get.toNamed('/NewCard');
                    },
                    child: MyText(text: 'Add New Card', fontWeight: FontWeight.w700, fontSize: 13, color: MyColors.primary)),
              ],
            ),
            SizedBox(height: 23),
            SizedBox(
              height: 350,
              width: double.infinity,
              child: ListView.builder(
                itemCount: paymentController.image.length,
                primary: true,
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                return  Padding(
                  padding: const EdgeInsets.symmetric(vertical: 11.5),
                  child: Card(
                    margin: EdgeInsets.zero,
                    elevation: 0.2,
                    color: MyColors.white,
                    child: InkWell(
                      onTap: (){
                        paymentController.select.value = index;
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
                                  SizedBox(width: 20,),
                                  SvgPicture.asset(paymentController.image[index],height: 27,width: 27,),
                                  SizedBox(width: 10,),
                                  MyText(text: paymentController.text[index], fontWeight: FontWeight.w700, fontSize: 15, color: MyColors.black),
                                ],
                              ),
                              Row(
                                children: [
                                 Obx(() =>  Radio(
                                   value: paymentController.select == index ? false : true,
                                   groupValue: false,
                                   onChanged: null,
                                   hoverColor: Colors.yellow,
                                   fillColor: WidgetStatePropertyAll(MyColors.primary),
                                   activeColor: MyColors.primary,
                                 ),),
                                  SizedBox(width: 27,)
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },),
            ),
            SizedBox(height: 190,),
            Button(text: 'Continue',onTapped: (){
              Get.toNamed('/ConfirmPayment');
            },),
        ],
        ),
      ),
    );
  }
}
