import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfileIntoListWidget extends StatelessWidget {
  final String title;
  final String subTitle;
  final Icon? icon;
  final SvgPicture? image;
  final VoidCallback onTap;

  const ProfileIntoListWidget({
    super.key,
    required this.title,
    required this.subTitle,
    this.icon,
    this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.listTileColor,
          borderRadius: BorderRadius.circular(16),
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
              child: icon ?? image ?? const SizedBox(),
            ),
          ),
          title: Text(
            title,
            style: AppTextStyles.text5_16,
          ),
          subtitle: Text(
            subTitle,
            style: AppTextStyles.text4_12,
          ),
          trailing: SvgPicture.asset("assets/svgIcon/forward.svg"),
        ),
      ),
    );
  }
}
