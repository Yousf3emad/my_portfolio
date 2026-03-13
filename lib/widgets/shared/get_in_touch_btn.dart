import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';

class GetInTouchBtn extends StatelessWidget {
  const GetInTouchBtn({super.key, this.width = 250.0, required this.onPressed});
  final double width;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: kBottomNavigationBarHeight,
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: CustomColors.yellowPrimary,
        ),
        child: Text(
          'Get in Touch',
          style: TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.w600,
            color: CustomColors.whitePrimary,
          ),
        ),
      ),
    );
  }
}
