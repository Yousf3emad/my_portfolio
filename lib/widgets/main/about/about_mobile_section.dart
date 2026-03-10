import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';
import 'package:my_portfolio/widgets/main/about/about_txt.dart';
import 'package:my_portfolio/widgets/main/about/get_in_touch_btn.dart';

class AboutMobileSection extends StatelessWidget {
  const AboutMobileSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    return Container(
                margin: const EdgeInsets.symmetric(horizontal: 40.0,vertical: 30.0),
                
                constraints: const BoxConstraints(minHeight: 350.0),
                child: Flexible(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: [
                            CustomColors.scaffoldBg.withOpacity(0.5),
                            CustomColors.scaffoldBg.withOpacity(0.5),
                          ],
                        ).createShader(bounds),
                        blendMode: BlendMode.srcATop,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16.0),
                          child: Center(
                            child: Image.asset(
                            'assets/portfolio_mobile.png',
                            height: 350,
                          fit: BoxFit.fill,
                            filterQuality: FilterQuality.high,
                          ),
                          )
                        ),
                      ),
                      SizedBox(height: 30.0),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AboutTxt(fontSize: 24.0),
                          const SizedBox(height: 15.0),
                          const GetInTouchBtn(),
                        ],
                      ),
                      
                    ],
                  ),
                ),
              );
  }
}