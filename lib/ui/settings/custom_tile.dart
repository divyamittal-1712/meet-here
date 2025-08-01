import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:flutter/material.dart';

class CustomTile extends StatelessWidget {
  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget trailing;
  final VoidCallback? onTap;
  final double size;
  final Widget? child;

  const CustomTile({
    super.key,
    this.leading,
    required this.title,
    required this.trailing,
    this.subtitle,
    this.onTap,
    this.size = 16,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.only(left: 12, right: 12), // Removed bottom padding
        decoration: BoxDecoration(
          color: AppColors.listTileColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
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
                style: AppTextStyles.text4_12.copyWith(color: AppColors.black33),
              )
                  : null,
              trailing: trailing,
            ),
            if (child != null)
              Padding(
                padding: const EdgeInsets.only(left: 5, right: 16), // Removed bottom padding
                child: DefaultTextStyle(
                  style: AppTextStyles.text4_12.copyWith(
                    color: AppColors.black33,
                    height: 1.4,
                  ),
                  child: child!,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
