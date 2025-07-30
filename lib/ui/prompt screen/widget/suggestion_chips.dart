import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:flutter/material.dart';

class SuggestionChip extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const SuggestionChip({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        margin: const EdgeInsets.only(right: 10, bottom: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor : AppColors.whiteE9,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: AppTextStyles.text7_16.copyWith(color: isSelected?AppColors.white:AppColors.black),
          // style: TextStyle(
          //   color: isSelected ? Colors.white : Colors.black,
          //   fontWeight: FontWeight.w600,
          // ),
        ),
      ),
    );
  }
}
