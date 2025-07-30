import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; // Add this
import 'package:base_flutter/constants/colors.dart';

class NotificationTile extends StatelessWidget {
  final Color color;
  final String? svgAssetPath; // SVG path instead of IconData
  final Color? iconColor;
  final Image? image;
  final String title;
  final String subtitle;
  final String time;
  final bool isNew;
  final bool is1Week;

  const NotificationTile({
    super.key,
    required this.color,
    this.svgAssetPath,
    this.image,
    this.iconColor,
    required this.title,
    required this.subtitle,
    required this.time,
    this.isNew = false,
    this.is1Week = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: is1Week ? AppColors.grayFA : color,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar / Image / SVG
          SizedBox(height: 10,),
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.listTileColor,
            child: image != null
                ? ClipOval(
              child: SizedBox(
                height: 36,
                width: 36,
                child: FittedBox(fit: BoxFit.cover, child: image),
              ),
            )
                : svgAssetPath != null
                ? SvgPicture.asset(
              svgAssetPath!,
              height: 20,
              width: 20,
              colorFilter: iconColor != null
                  ? ColorFilter.mode(iconColor!, BlendMode.srcIn)
                  : null,
            )
                : const SizedBox(),
          ),

          const SizedBox(width: 10),

          // Texts and button
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.text7_14.copyWith(color: AppColors.black),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: AppTextStyles.text5_14,
                ),
                if (isNew)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Container(
                      height: 34,
                      width: 115,
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(46),
                      ),
                      child: Center(
                        child: TextView(
                          text: "View Message",
                          weight: FontWeight.w500,
                          size: 14,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  )
              ],
            ),
          ),

          // Time
          Text(
            time,
            style: AppTextStyles.text5_12.copyWith(color: AppColors.gray80),
          ),
        ],
      ),
    );
  }
}
