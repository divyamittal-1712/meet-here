import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:flutter/material.dart';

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
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Container(
            height: 32,
            width: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color.fromRGBO(241, 241, 248, 1),
            ),
            child: Center(
              child: Icon(
                Icons.arrow_back_ios,
                size: 18,
              ),
            ),
          ),
        ),
        title: TextView(
          text: "EDIT",
          size: 16,
          weight: FontWeight.w500,
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: TextView(
              text: "RESET",
              size: 16,
              color: AppColors.primaryColor,
              typeFace: TypeFace.medium,
              weight: FontWeight.w500,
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
