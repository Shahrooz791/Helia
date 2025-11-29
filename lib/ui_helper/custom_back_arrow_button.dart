import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:helia/ui_helper/custom_colors.dart';

class BackArrowButton extends StatelessWidget {
  const BackArrowButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        fixedSize: Size(15, 19),
      ),

      onPressed: () {
        Get.back();
      },
      icon: Icon(Icons.arrow_back_outlined, color: MyColors.black),
    );
  }
}
