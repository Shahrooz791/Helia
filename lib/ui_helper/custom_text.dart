import 'package:flutter/material.dart';

class MyText extends StatelessWidget {
  String text;
  FontWeight fontWeight;
  double fontSize;
  Color color;
  TextAlign? textAlign;

  MyText({
    super.key,
    required this.text,
    required this.fontWeight,
    required this.fontSize,
    required this.color,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: fontWeight,
        fontFamily: 'Urbanist',
        fontSize: fontSize,
        color: color,
      ),
      textAlign: textAlign,
    );
  }
}
