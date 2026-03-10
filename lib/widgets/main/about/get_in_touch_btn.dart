import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';

class GetInTouchBtn extends StatelessWidget {
  const GetInTouchBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250.0,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: CustomColors.yellowPrimary,
        ),
        child: Text(
          'Get in Touch',
          style: TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.w500,
            color: CustomColors.whitePrimary,
          ),
        ),
      ),
    );
  }
}
