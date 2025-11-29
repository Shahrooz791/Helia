import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/home_controller.dart';
import 'package:helia/paractice%20two.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_text.dart';

class Paractice extends StatefulWidget {
  const Paractice({super.key});

  @override
  State<Paractice> createState() => _ParacticeState();
}

class _ParacticeState extends State<Paractice> {

  final HomeController homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: 3,
        itemBuilder: (context, index) {
          return Container(
            height: 240,
            width: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: MyColors.white,
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Image(
                    image: AssetImage('assets/images/home/Mask Group (2).png'),
                    width: 120,
                    height: 100,
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: MyText(
                      text: 'President Mila De Hotel',
                      fontWeight: FontWeight.w700,
                      fontSize: 17,
                      color: MyColors.black,
                    ),
                  ),
                  SizedBox(height: 2),
                  Row(
                    children: [
                      SizedBox(width: 5),
                      SvgPicture.asset('assets/images/home/Star.svg'),
                      SizedBox(width: 3),
                      MyText(
                        text: '4.8',
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: MyColors.primary,
                      ),
                      SizedBox(width: 8),
                      MyText(
                        text: 'Paris, France',
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        color: MyColors.darkGreyTwo,
                      ),
                    ],
                  ),
                  SizedBox(height: 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SizedBox(width: 5),
                          MyText(
                            text: '\$35 ',
                            fontWeight: FontWeight.w700,
                            fontSize: 20,
                            color: MyColors.primary,
                          ),
                          MyText(
                            text: '/ night',
                            fontWeight: FontWeight.w400,
                            fontSize: 10,
                            color: MyColors.darkGreyTwo,
                          ),
                        ],
                      ),
                      Obx(() {
                        return InkWell(
                          onTap: () {
                            if (homeController.temp.contains(
                              homeController.recentBook[index].toString(),
                            )) {
                              homeController.add(
                                homeController.recentBook[index].toString(),
                              );
                            } else {
                              // homeController.add(
                              //   homeController.recentBook[index].toString(),
                              // );
                              Get.snackbar('', 'confirm to remove');
                              Get.bottomSheet(
                                Container(
                                  height: 320,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: MyColors.white,
                                    borderRadius: BorderRadius.circular(40),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 24,
                                    ),
                                    child: Column(
                                      children: [
                                        SizedBox(height: 30),
                                        MyText(
                                          text: 'Remove from Bookmark?',
                                          fontWeight: FontWeight.w700,
                                          fontSize: 23,
                                          color: MyColors.black,
                                        ),
                                        SizedBox(height: 20),
                                        Divider(color: MyColors.greyFour),
                                        SizedBox(height: 20),
                                        Row(
                                          children: [
                                            ElevatedButton(
                                              onPressed: () {
                                                Get.back();
                                              },
                                              child: Text('Cancel'),
                                            ),
                                            ElevatedButton(
                                              onPressed: () {
                                                homeController.add(
                                                  homeController
                                                      .recentBook[index]
                                                      .toString(),
                                                );
                                                //Get.back();
                                              },
                                              child: Text('Confirm'),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }
                          },
                          child:
                              homeController.temp.contains(
                                homeController.recentBook[index].toString(),
                              )
                              ? SvgPicture.asset(
                                  'assets/images/home/Group (5).svg',
                                  height: 20,
                                  width: 15,
                                )
                              : SvgPicture.asset(
                                  'assets/images/home/Bookmark (2).svg',
                                  height: 24,
                                  width: 17,
                                ),
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// class PracticeController extends GetxController {
//   RxList<String> text = ['data 1', 'data 2', 'data 3', 'data 4'].obs;
//
//   RxList temp = [].obs;
//
//   add(String value) {
//     temp.add(value);
//   }
//
//   remove(String value) {
//     temp.remove(value);
//   }
// }
