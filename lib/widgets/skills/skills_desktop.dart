import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';
import 'package:my_portfolio/constants/skills_items.dart';


class SkillsDesktop extends StatelessWidget {
  const SkillsDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // PlatForms
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 450),
          child: Wrap(
            spacing: 5.0,
            runSpacing: 5.0,
            children: [
              for (int i = 0; i < platformItems.length; i++)
                Container(
                  width: 200.0,
                  decoration: BoxDecoration(
                    color: CustomColors.bgLight2,
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 10.0,
                    ),
                    leading: Image.asset(
                      platformItems[i]['img']!,
                      color: platformItems[i]['color'] as Color,
                      width: 26,
                    ),
                    title: Text(
                      platformItems[i]['title']!,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: CustomColors.whitePrimary,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        SizedBox(width: 50),
        // Skills
        Flexible(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Wrap(
              spacing: 10.0,
              runSpacing: 10.0,
              children: [
                for (int i = 0; i < skillsItems.length; i++)
                  Chip(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(40.0),
                      side: BorderSide(
                        color: CustomColors.scaffoldBg,
                        width: 1.5,
                      ),
                    ),
                    backgroundColor: CustomColors.scaffoldBg,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 12.0,
                    ),
                    label: Text(skillsItems[i]['title']!),
                    avatar: Image.asset(skillsItems[i]['img']!),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
