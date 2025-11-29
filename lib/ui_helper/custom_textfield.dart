import 'package:flutter/material.dart';
import 'package:helia/ui_helper/custom_colors.dart';

class InputField extends StatelessWidget {
  BorderSide? borderSide;
  Color? bgColors;
  String hintText;
  TextStyle? hintTextStyle;
  Widget? prefixIcon;
  Widget? suffixIcon;
  bool? obscureText;
  VoidCallback? onTapped;
  TextAlignVertical? textAlignVertical;
  bool? enable;
  EdgeInsetsGeometry? contentPadding;
  ValueChanged<String>? onChanged;
  VoidCallback? onEditingComplete;
  TextInputType? keyboardType;
  TextEditingController? controller;

  InputField({
    super.key,
    this.borderSide = BorderSide.none,
    this.bgColors,
    required this.hintText,
    this.hintTextStyle,
    this.suffixIcon,
    this.prefixIcon,
    this.obscureText = false,
    this.onTapped,
    this.textAlignVertical = TextAlignVertical.center,
    this.enable = false,
    this.contentPadding,
    this.onChanged,
    this.onEditingComplete,
    this.keyboardType,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      onChanged: onChanged,
      onEditingComplete: onEditingComplete,
      textAlign: TextAlign.left,
      obscuringCharacter: '●',
      obscureText: obscureText!,
      onTap: onTapped,
      textAlignVertical: textAlignVertical,
      readOnly: enable!,
      style: TextStyle(
        color: MyColors.black,
        fontWeight: FontWeight.w600,
        fontSize: 14,
        fontFamily: 'Urbanist',
      ),
      decoration: InputDecoration(
        focusColor: Colors.yellow,
        iconColor: Colors.yellow,
        contentPadding: contentPadding,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        hintText: hintText,
        hintStyle:
            hintTextStyle ??
            TextStyle(
              fontWeight: FontWeight.w400,
              fontFamily: 'Urbanist',
              fontSize: 14,
              color: MyColors.darkGrey,
            ),
        filled: true,
        fillColor:  bgColors ?? MyColors.grey,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: borderSide!,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: borderSide!,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: borderSide!,
        ),
      ),
    );
  }
}
