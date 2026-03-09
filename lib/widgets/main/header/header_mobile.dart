import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';
import 'package:my_portfolio/constants/styles.dart';
import 'package:my_portfolio/widgets/main/header/logo.dart';

class HeaderMobile extends StatelessWidget {
  const HeaderMobile({super.key,this.onMenueTap});
  final VoidCallback? onMenueTap;

  @override
  Widget build(BuildContext context) {
    return Container(
            width: double.maxFinite,
            height: 50,
            margin: const EdgeInsets.symmetric(
              vertical: 10.0,
              horizontal: 20.0,
            ),
            decoration: KHeaderDecoration,
            child: Row(
              children: [
                Logo(),
                Spacer(),
                IconButton(
                  onPressed: onMenueTap,
                  icon: Icon(
                    Icons.menu,
                    color: CustomColors.whitePrimary,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 15.0,)
              ],
            ),
          );
  }
}