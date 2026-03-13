import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container( 
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                width: double.maxFinite,
                child: Text('Made by Yousf 3mad with Flutter ❤️',style: TextStyle(
                  fontWeight: FontWeight.w400,
                  color: CustomColors.whiteSecondary),),
              );
  }
}