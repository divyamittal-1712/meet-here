import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:flutter/material.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';

class NotificationTile extends StatelessWidget {
  final Color color;
  final IconData? icon;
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
    this.icon,
    this.image,
    this.iconColor,
    required this.title,
    required this.subtitle,
    required this.time,
    this.isNew = false, this.is1Week=false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: is1Week?AppColors.grayFA: color,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar or Icon
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.listTileColor,
            child: image != null
                ? ClipOval(child: image)
                : icon != null
                ? Icon(icon, size: 20, color: iconColor)
                : const SizedBox(),
          ),
          const SizedBox(width: 15),

          // Text and NEW badge
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  text: title,
                  size: 14,
                  weight: FontWeight.w700,
                  color: is1Week?AppColors.gray80:Colors.black,
                ),
                const SizedBox(height: 4),
                TextView(
                  text: subtitle,
                  size: 14,
                  weight: FontWeight.w500,
                  color: is1Week?AppColors.gray80:Colors.black,
                ),
                if (isNew) ...[
                  const SizedBox(height: 6),
                  Container(
                    height: 34,
                    width: 115,
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(46),
                    ),
                    child: Center(child: TextView(text: "View Message",weight: FontWeight.w500,size: 14,color: AppColors.white,),),
                  )
                ],
              ],
            ),
          ),

          // Time at top-right
          TextView(
            text: time,
            color: AppColors.gray80,
            size: 12,
            weight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
