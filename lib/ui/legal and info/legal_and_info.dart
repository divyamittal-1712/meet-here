import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/common/utils.dart';
import 'package:base_flutter/ui/contact%20us/contact_us.dart';
import 'package:base_flutter/ui/faq/faq_screen.dart';
import 'package:base_flutter/ui/settings/custom_tile.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class LegalAndInfo extends StatefulWidget {
  const LegalAndInfo({super.key});

  @override
  State<LegalAndInfo> createState() => _LegalAndInfo();
}

class _LegalAndInfo extends State<LegalAndInfo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          leading: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const CircleAvatar(
                backgroundColor: Color(0xFFF1F1F8),
                radius: 16,
                child: Icon(Icons.arrow_back_ios, size: 16, color: Colors.black),
              ),
            ),
          ),
          title: TextView(text: "LEGAL AND INFO",size: 16,weight: FontWeight.w500,)
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30,),
            CustomTile(leadingIcon: Icons.verified_user_outlined, title: "Privacy Policy", subtitle:"It will get temporarily inactive",trailing: Icon(Icons.arrow_forward_ios,size: 14,color: AppColors.black33,)

            ),
            SizedBox(height: 20,),
            CustomTile(leadingIcon: Icons.task_outlined, title: "Terms and Conditions", subtitle: "All your data will be lost", trailing: Icon(Icons.arrow_forward_ios,size: 14,color: AppColors.black33,)),
            SizedBox(height: 20,),
            CustomTile(leadingIcon: Icons.help_outline, title: "FAQ's",
                trailing: Icon(Icons.arrow_forward_ios,color: AppColors.black33,size: 14,),
                subtitle: "All your data will be lost",
              onTap: (){
              pushPage(context: context, page: FaqScreen());
              },
            ),SizedBox(height: 20,),
            CustomTile(leadingIcon: Icons.mail_outline, title: "Contact Us",
                trailing: Icon(Icons.arrow_forward_ios,color: AppColors.black33,size: 14,),
                subtitle: "All your data will be lost",
              onTap: (){
              pushPage(context: context, page: ContactUs());
              },
            ),
          ],
        ),
      ),
    );
  }
}
