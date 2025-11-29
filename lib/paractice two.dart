import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/home_controller.dart';
import 'package:helia/controllers/recently_booked_controller.dart';
import 'package:helia/controllers/search_page_controller.dart';
import 'package:helia/paractice.dart';
import 'package:helia/ui_helper/custom_button.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_text.dart';

class PracticeTwo extends StatefulWidget {
  const PracticeTwo({super.key});

  @override
  State<PracticeTwo> createState() => _PracticeTwoState();
}

class _PracticeTwoState extends State<PracticeTwo> {
  final HomeController homeController = Get.put(HomeController());
  final RecentlyBookedController recentlyBookedController = Get.put(
    RecentlyBookedController(),
  );

  final SearchPageController searchPageController = Get.put(SearchPageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            Divider(color: MyColors.greyFour,),
            SizedBox(height: 15,),
            Align(
                alignment: Alignment.centerLeft,
                child: MyText(text: 'Recent', fontWeight: FontWeight.w700, fontSize: 18, color: MyColors.black)),
            Expanded(
              child: ListView.builder(
                itemCount: searchPageController.recents.length,
                itemBuilder: (context, index) {
                  return   Obx(() {
                    return  Visibility(
                      visible: searchPageController.recentsValue[index],
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MyText(text: searchPageController.recents[index], fontWeight: FontWeight.w500, fontSize: 18, color: MyColors.greyFive),
                            InkWell(
                                onTap: (){
                                  searchPageController.recentClosed(index);
                                },
                                child: SvgPicture.asset('assets/images/search/Auto Layout Horizontal.svg')),
                          ],
                        ),
                      ),
                    );
                  },);
                },),
            ),
          ],
        ),
      ),
    );
  }
}
