import 'package:flutter/material.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';

class CustomTile extends StatelessWidget {
  final IconData? leadingIcon;
  final String title;
  final String? subtitle;
  final Widget trailing;
  final VoidCallback? onTap;
  final double size;

  const CustomTile({
    super.key,
    this.leadingIcon,
    required this.title,
    required this.trailing, this.subtitle,this.onTap, this.size=16,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.listTileColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          leading: leadingIcon!=null? Icon(leadingIcon, size: 20):null,
          title: TextView(
            text: title,
            size: size,
            color: AppColors.black33,
            weight: FontWeight.w500,
          ),
          subtitle: subtitle != null
              ? TextView(
            text: subtitle!,
            weight: FontWeight.w400,
            size: 12,
            color: AppColors.black33,
          )
              : null,
          trailing: trailing,
        ),
      ),
    );
  }
}
