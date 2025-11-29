import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/payment_choosed_controller.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';

import '../../ui_helper/custom_text.dart';

class PaymentChoosed extends StatefulWidget {
  const PaymentChoosed({super.key});

  @override
  State<PaymentChoosed> createState() => _PaymentChoosedState();
}

class _PaymentChoosedState extends State<PaymentChoosed> {
  final PaymentChoosedController paymentChoosedController = Get.put(
    PaymentChoosedController(),
  );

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
                SvgPicture.asset(
                  'assets/images/hotel_detail/Auto Layout Horizontal (1).svg',
                  height: 24,
                  width: 24,
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(
                  text: 'Payment Methods',
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                  color: MyColors.black,
                ),
                MyText(
                  text: 'Add New Card',
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: MyColors.primary,
                ),
              ],
            ),
            SizedBox(height: 20),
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
                    child: index ==  3 ?  Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyText(text: 'Pay with Debit/Credit Card', fontWeight: FontWeight.w700, fontSize: 15, color: MyColors.black),
                        SizedBox(height: 23,),
                        Card(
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
                        )
                      ],
                    ) : Card(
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
            SizedBox(height: 100,),
            Button(text: 'Continue',onTapped: (){
              Get.toNamed('/ConfirmPayment');
            },),
          ],
        ),
      ),
    );
  }
}
