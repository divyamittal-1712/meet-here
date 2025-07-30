import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/common/utils.dart';
import 'package:base_flutter/ui/contact%20us/contact_us.dart';
import 'package:base_flutter/ui/faq/faq_screen.dart';
import 'package:base_flutter/ui/settings/custom_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
              child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg")
            ),
          ),
          title: Text("LEGAL AND INFO",style: AppTextStyles.text5_16.copyWith(color: AppColors.black),)
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30,),
            CustomTile(leading: SvgPicture.asset("assets/svgIcon/shield2.svg"), title: "Privacy Policy", subtitle:"It will get temporarily inactive",trailing: Icon(Icons.arrow_forward_ios,size: 14,color: AppColors.black33,)

            ),
            SizedBox(height: 20,),
            CustomTile(leading: SvgPicture.asset("assets/svgIcon/tc.svg"), title: "Terms and Conditions", subtitle: "All your data will be lost", trailing: Icon(Icons.arrow_forward_ios,size: 14,color: AppColors.black33,)),
            SizedBox(height: 20,),
            CustomTile(leading: SvgPicture.asset("assets/svgIcon/help.svg"), title: "FAQ's",
                trailing: Icon(Icons.arrow_forward_ios,color: AppColors.black33,size: 14,),
                subtitle: "All your data will be lost",
              onTap: (){
              pushPage(context: context, page: FaqScreen());
              },
            ),
            SizedBox(height: 20,),
            CustomTile(leading: SvgPicture.asset("assets/svgIcon/mail.svg"), title: "Contact Us",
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
