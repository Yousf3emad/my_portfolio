import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';
import 'package:my_portfolio/constants/nav_items.dart';
import 'package:my_portfolio/constants/styles.dart';
import 'package:my_portfolio/widgets/main/header/logo.dart';

class HeaderDesktop extends StatelessWidget {
  const HeaderDesktop({super.key, required this.onNavItemTap});
final Function(int) onNavItemTap;
  @override
  Widget build(BuildContext context) {
    return Container(
            width: double.maxFinite,
            height: 60,
            margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
            decoration: KHeaderDecoration,
            child: Row(
              children: [
                // Logo
                Logo(),
                const Spacer(),
                for (int i = 0; i < navItems.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(right: 20.0),
                    child: TextButton(
                      onPressed: () {
                        onNavItemTap(i);
                      },
                      child: Text(
                        navItems[i],
                        style: const TextStyle(
                          color: CustomColors.whitePrimary,
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
  }
}