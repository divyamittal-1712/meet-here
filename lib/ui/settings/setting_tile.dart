import 'package:flutter/material.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';

class SettingsTile extends StatelessWidget {
  final IconData leadingIcon;
  final String title;
  final Widget trailing;

  const SettingsTile({
    super.key,
    required this.leadingIcon,
    required this.title,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.listTileColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(leadingIcon, size: 20),
        title: TextView(
          text: title,
          size: 16,
          color: AppColors.black33,
          weight: FontWeight.w500,
        ),
        trailing: trailing,
      ),
    );
  }
}
