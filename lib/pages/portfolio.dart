import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';
import 'package:my_portfolio/constants/sizes.dart';
import 'package:my_portfolio/constants/skills_items.dart';
import 'package:my_portfolio/widgets/contacts/contact_section.dart';
import 'package:my_portfolio/widgets/contacts/custom_txt_form_field.dart';
import 'package:my_portfolio/widgets/main/about/about_desktop_section.dart';
import 'package:my_portfolio/widgets/main/about/about_mobile_section.dart';
import 'package:my_portfolio/widgets/shared/get_in_touch_btn.dart';
import 'package:my_portfolio/widgets/main/header/header_desktop.dart';
import 'package:my_portfolio/widgets/main/header/header_mobile.dart';
import 'package:my_portfolio/widgets/main/header/mobile_drawer.dart';
import 'package:my_portfolio/widgets/skills/skills_desktop.dart';
import 'package:my_portfolio/widgets/skills/skills_mobile.dart';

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
              //if (constraints.maxWidth >= kMinDesktopWidth)
              //AboutDesktopSection()
              //else
              //AboutMobileSection(),
              // Skills
              /*Container(
                width: screenWidth,
                padding: const EdgeInsets.fromLTRB(25, 20, 25, 60),
                color: CustomColors.bgLight,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  
                  children: [
                    // Title
                    Text(
                      'What I can do',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: CustomColors.whitePrimary,
                      ),
                    ),
                    SizedBox(height: 30),

                    if(constraints.maxWidth >= kMinDesktopWidth)
                    SkillsDesktop()
                    else
                    SkillsMobile(),
                         
                  ],
                ),
              ),*/
              // Projects
              Container(
                color: Colors.grey,
                width: double.maxFinite,
                height: 100.0,
              ),
              SizedBox(height: 30),
              // Contact
              ContactSection(),
              // Footer
              Container(
                color: Colors.blue,
                width: double.maxFinite,
                height: 300,
              ),
            ],
          ),
        );
      },
    );
  }
}
