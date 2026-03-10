import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';

class AboutTxt extends StatelessWidget {
  const AboutTxt({super.key,this.fontSize = 30.0});

  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
                          "Hi,\nI'm Youssef Emad\nA Flutter Developer",
                          style: TextStyle(
                            fontSize: fontSize,
                            fontWeight: FontWeight.bold,
                            color: CustomColors.whitePrimary,
                            height: 1.5,
                          ),
                        );
  }
}