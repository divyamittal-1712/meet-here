import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        leading: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg"),
        title: Text(
          "EDIT",
          style: AppTextStyles.text5_16,
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              "RESET",
              style: AppTextStyles.text5_16,
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: screenHeight / 40,
            ),
            TextView(
              text: "First Name*",
              size: 14,
              weight: FontWeight.w500,
              color: AppColors.black33,
            )
          ],
        ),
      ),
    );
  }
}
