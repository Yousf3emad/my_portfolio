import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';

class CustomTxtFormField extends StatelessWidget {
  const CustomTxtFormField({
    super.key,
    required this.controller,
    this.maxLines = 1,
    required this.hintText,
  });
  final TextEditingController controller;
  final int? maxLines;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(cursorColor: CustomColors.yellowPrimary,
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(color: CustomColors.hintDark),
      decoration: InputDecoration(
        hint: Text(
          hintText, style: const TextStyle(color: CustomColors.hintDark,fontWeight: FontWeight.w500),),
        hintStyle: const TextStyle(
          color: CustomColors.hintDark),
        fillColor: CustomColors.whiteSecondary,
        contentPadding: const EdgeInsets.all(16.0),
        filled: true,
        focusedBorder: getInputBorder,
        enabledBorder: getInputBorder,
        border: getInputBorder,
      ),
    );
  }

  OutlineInputBorder get getInputBorder => OutlineInputBorder(
    borderRadius: BorderRadius.circular(10.0),
    borderSide: BorderSide.none,
  );
}
