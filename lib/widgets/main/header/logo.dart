import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
                  backgroundColor: CustomColors.bgLight2,
                  child: const Text(
                    'YE',
                    style: TextStyle(
                    
                      fontWeight: FontWeight.bold,
                      color: CustomColors.yellowSecondary,
                    ),
                  ),
                );
  }
}