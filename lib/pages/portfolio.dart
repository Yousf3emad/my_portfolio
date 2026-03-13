import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';
import 'package:my_portfolio/constants/nav_items.dart';
import 'package:my_portfolio/constants/sizes.dart';
import 'package:my_portfolio/widgets/contacts/contact_section.dart';
import 'package:my_portfolio/widgets/footer.dart';
import 'package:my_portfolio/widgets/main/about/about_desktop_section.dart';
import 'package:my_portfolio/widgets/main/about/about_mobile_section.dart';
import 'package:my_portfolio/widgets/main/header/header_desktop.dart';
import 'package:my_portfolio/widgets/main/header/header_mobile.dart';
import 'package:my_portfolio/widgets/main/header/drawer_mobile.dart';
import 'package:my_portfolio/widgets/skills/skills_desktop.dart';
import 'package:my_portfolio/widgets/skills/skills_mobile.dart';

class Portfolio extends StatelessWidget {
  Portfolio({super.key});

  final scaffoldKey = GlobalKey<ScaffoldState>();
  final scrollController = ScrollController();

  // Scroll Keys for scrolling to sections
  final List<GlobalKey> scrollNavBarKeys = List.generate(
    navItems.length,
    (_) => GlobalKey(),
  );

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
              : DrawerMobile(
                  onNavMenueItemTap: (int navIndex) {
                    scaffoldKey.currentState?.closeEndDrawer();
                    // call function to scroll to section
                    scrollToSection(navIndex);
                  },
                ),
          backgroundColor: CustomColors.scaffoldBg,
          body: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              children: [
                SizedBox(key: scrollNavBarKeys.first),
                // Main
                if (constraints.maxWidth >= kMinDesktopWidth)
                  HeaderDesktop(
                    onNavItemTap: (int navIndex) {
                      // call function to scroll to section
                      scrollToSection(navIndex);
                    },
                  )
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

                // Skills
                Container(
                  key: scrollNavBarKeys[1],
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
                      SizedBox(height: 50),
                      if (constraints.maxWidth >= kMinDesktopWidth)
                        SkillsDesktop()
                      else
                        SkillsMobile(),
                    ],
                  ),
                ),

                // Projects
                Container(
                  key: scrollNavBarKeys[2],
                  color: Colors.grey,
                  width: double.maxFinite,
                  height: 100.0,
                ),
                SizedBox(height: 30),

                // Contact
                ContactSection(key: scrollNavBarKeys[3]),

                // Footer
                Footer(),
              ],
            ),
          ),
        );
      },
    );
  }

  // Scrolling to Section Fct
  void scrollToSection(int navIndex) {
    if (navIndex < scrollNavBarKeys.length) {
      final targetContext = scrollNavBarKeys[navIndex].currentContext;
      if (targetContext != null) {
        Scrollable.ensureVisible(
          targetContext,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    }
  }
}
