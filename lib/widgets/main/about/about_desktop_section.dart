import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';
import 'package:my_portfolio/widgets/main/about/about_txt.dart';
import 'package:my_portfolio/widgets/shared/get_in_touch_btn.dart';

class AboutDesktopSection extends StatelessWidget {
  const AboutDesktopSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    return Container(
                margin: const EdgeInsets.symmetric(horizontal: 20.0),
                height: screenSize.height / 1.2,
                constraints: const BoxConstraints(minHeight: 350.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const AboutTxt(),
                        const SizedBox(height: 15.0),
                         GetInTouchBtn(onPressed: (){},)
                      ],
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16.0),
                      child: Image.asset(
                        'assets/portfolio_desktop.png',
                        width: screenWidth / 4,
                        height: screenSize.height / 1.4,
                        fit: BoxFit.cover,
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                  ],
                ),
              );
  }
}