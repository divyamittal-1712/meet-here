import 'package:base_flutter/constants/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';

class CustomTile extends StatelessWidget {
  final Widget? leading; // ✅ Updated: accept any widget (Icon, Svg, Image, etc.)
  final String title;
  final String? subtitle;
  final Widget trailing;
  final VoidCallback? onTap;
  final double size;

  const CustomTile({
    super.key,
    this.leading,
    required this.title,
    required this.trailing,
    this.subtitle,
    this.onTap,
    this.size = 16,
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
          leading: leading != null
              ? SizedBox(
            height: 24,
            width: 24,
            child: Center(child: leading),
          )
              : null,
          title: Text(
             title,
            style: AppTextStyles.text5_16,
          ),
          subtitle: subtitle != null
              ? Text(
             subtitle!,
            style: AppTextStyles.text4_12.copyWith(color:AppColors.black33),
          )
              : null,
          trailing: trailing,
        ),
      ),
    );
  }
}

