import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/colors.dart';
import 'package:my_portfolio/constants/sizes.dart';
import 'package:my_portfolio/constants/sns_items.dart';
import 'package:my_portfolio/widgets/contacts/custom_txt_form_field.dart';
import 'package:my_portfolio/widgets/shared/get_in_touch_btn.dart';
import 'dart:js' as js;

class ContactSection extends StatelessWidget {
  ContactSection({super.key});
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(25.0, 20, 25, 60),
      color: CustomColors.bgLight,
      width: double.maxFinite,
      child: Column(
        children: [
          Text(
            'Get in touch',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: CustomColors.whitePrimary,
            ),
          ),
          SizedBox(height: 50),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 700.0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth >= kMinDesktopWidth) {
                  return buildNameEmailFieldsDesktop();
                } else {
                  return buildNameEmailFieldsMobile();
                }
              },
            ),
          ),
          SizedBox(height: 15),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 700.0),
            child: CustomTxtFormField(
              controller: messageController,
              hintText: 'Your message',
              maxLines: 15,
            ),
          ),
          SizedBox(height: 20),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 700.0),
            child: GetInTouchBtn(width: double.maxFinite, onPressed: () {}),
          ),
          SizedBox(height: 30),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 350.0),
            child: Divider(color: CustomColors.hintDark.withOpacity(0.5)),
          ),
          SizedBox(height: 15.0),
          // SNS Icon BTN Links
          Wrap(
            spacing: 12.0,
            runSpacing: 12.0,
            alignment: WrapAlignment.center,
            children: [
              for (var i = 0; i < snsItems.length; i++)
                InkWell(
                  onTap: () {
                    js.context.callMethod('open', [snsItems[i]['url']]);
                  },
                  child: Image.asset(snsItems[i]['icon'] ?? '', width: 28.0),
                ),
            ],
          ),
        ],
      ),
    );
  }

  // Name and Email Fields For Desktop,
  Row buildNameEmailFieldsDesktop() => Row(
    children: [
      // Name
      Flexible(
        child: CustomTxtFormField(
          controller: nameController,
          hintText: 'Your name',
        ),
      ),
      // Email
      SizedBox(width: 15),
      Flexible(
        child: CustomTxtFormField(
          controller: emailController,
          hintText: 'Your email',
        ),
      ),
    ],
  );

  // Name and Email Fields For Mobile,
  Column buildNameEmailFieldsMobile() => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      // Name
      Flexible(
        child: CustomTxtFormField(
          controller: nameController,
          hintText: 'Your name',
        ),
      ),
      // Email
      SizedBox(height: 15),
      Flexible(
        child: CustomTxtFormField(
          controller: emailController,
          hintText: 'Your email',
        ),
      ),
    ],
  );
}
