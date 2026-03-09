import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';
import 'package:my_portfolio/constants/sizes.dart';
import 'package:my_portfolio/widgets/main/header/header_desktop.dart';
import 'package:my_portfolio/widgets/main/header/header_mobile.dart';
import 'package:my_portfolio/widgets/main/header/mobile_drawer.dart';

class Portfolio extends StatelessWidget {
  const Portfolio({super.key});

  @override
  Widget build(BuildContext context) {
    final scaffoldKey = GlobalKey<ScaffoldState>();
    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          key: scaffoldKey,
          endDrawer: constraints.maxWidth >= kMinDesktopWidth ? null : const MobileDrawer(),
          backgroundColor: CustomColors.scaffoldBg,
          body: ListView(
            children: [
              // Main
              if (constraints.maxWidth >= kMinDesktopWidth)
                const HeaderDesktop()
              else
                HeaderMobile(
                  onMenueTap: () {
                    scaffoldKey.currentState?.openEndDrawer();
                  },
                ),
                Image.asset(
                  'assets/portfolio_image.png',
                  width: 500,
                  height: 500,
                  
                ),
              // Projects
              Container(
                color: Colors.blue,
                width: double.maxFinite,
                height: 500,
              ),
              // Contact
              Container(
                color: Colors.blueGrey,
                width: double.maxFinite,
                height: 500,
              ),
              // Footer
              Container(
                color: Colors.blue,
                width: double.maxFinite,
                height: 500,
              ),
            ],
          ),
        );
      },
    );
  }
}
