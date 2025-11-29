import 'package:flutter/material.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_text.dart';

class Button extends StatelessWidget {
  String text;
  Color? bg;
  VoidCallback? onTapped;
  double? height;
  double? width;
  BorderSide? borderSide;
  TextStyle? textStyle;

  Button({
    super.key,
    required this.text,
    this.bg,
    this.onTapped,
    this.height = 50,
    this.width = double.infinity,
    this.borderSide = BorderSide.none,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        style: TextButton.styleFrom(
          backgroundColor: bg ?? MyColors.primary,
          padding: EdgeInsets.zero,
          side: borderSide,
        ),
        onPressed: onTapped,
        child: Text(
          text,
          style:
              textStyle ??
              TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: MyColors.white,
                fontFamily: 'Urbanist',
              ),
        ),
      ),
    );
  }
}
