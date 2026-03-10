import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';
import 'package:my_portfolio/constants/sizes.dart';
import 'package:my_portfolio/widgets/main/about/about_desktop_section.dart';
import 'package:my_portfolio/widgets/main/about/about_mobile_section.dart';
import 'package:my_portfolio/widgets/main/header/header_desktop.dart';
import 'package:my_portfolio/widgets/main/header/header_mobile.dart';
import 'package:my_portfolio/widgets/main/header/mobile_drawer.dart';

class Portfolio extends StatelessWidget {
  Portfolio({super.key});

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          key: scaffoldKey,
          endDrawer: constraints.maxWidth >= kMinDesktopWidth
              ? null
              : const MobileDrawer(),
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
              if (constraints.maxWidth >= kMinDesktopWidth)
                AboutDesktopSection()
              else
                AboutMobileSection(),
              // Projects
              Container(
                color: Colors.blue,
                width: double.maxFinite,
                height: 500,
                child: Row(
                  children: [
                    
                  ],
                ),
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
