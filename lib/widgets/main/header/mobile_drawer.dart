import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';
import 'package:my_portfolio/constants/nav_items.dart';

class MobileDrawer extends StatelessWidget {
  const MobileDrawer({super.key,});


  @override
  Widget build(BuildContext context) {
    
    return Drawer(
        backgroundColor: CustomColors.scaffoldBg,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 30),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: IconButton(
                onPressed: (){
                  Navigator.of(context).pop();
                },
                icon: Icon(
                  Icons.close,
                  color: CustomColors.whitePrimary,
                  size: 30,
                ),
                          ),
              ),
            ),
            for (int i = 0; i < navItems.length; i++)
              ListTile(
                titleTextStyle: TextStyle(
                  color: CustomColors.whitePrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
                leading: Icon(menueIcons[i]),
                title: Text(navItems[i]),
                onTap: () {
                  
                },
              ),
          ],
        ),
      );
  }
}