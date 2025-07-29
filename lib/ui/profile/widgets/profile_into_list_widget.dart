import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:flutter/material.dart';

class ProfileIntoListWidget extends StatelessWidget {
  final String title;
  final String subTitle;
  final Icon? icon;
  final Image? image;
  final VoidCallback onTap;
  const ProfileIntoListWidget(
      {super.key,
      required this.title,
      required this.subTitle,
      this.icon,
      this.image,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    // final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.listTileColor,
          borderRadius: BorderRadius.circular(12), // <-- Added border radius
        ),
        child: ListTile(
          onTap: onTap,
          leading: Container(
            height: screenWidth * 0.085,
            width: screenWidth * 0.085,
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: icon ?? image,
            ),
          ),
          title: TextView(
            text: title,
            size: 16,
            weight: FontWeight.w500,
            color: AppColors.black33,
          ),
          subtitle: TextView(
            text: subTitle,
            size: 12,
            weight: FontWeight.w400,
            color: AppColors.gray80,
          ),
          trailing: Icon(
            Icons.arrow_forward_ios,
            size: 14,
            color: AppColors.black33,
          ),
        ),
      ),
    );
  }
}
