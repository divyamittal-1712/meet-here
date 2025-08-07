// ignore_for_file: unused_local_variable

import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:flutter/material.dart';

class PlanOptionCard extends StatelessWidget {
  final String title;
  final String duration;
  final String price;
  final bool highlighted;
  final bool isCurrent;
  final VoidCallback? onTap;

  const PlanOptionCard({
    super.key,
    required this.title,
    required this.duration,
    required this.price,
    this.highlighted = false,
    this.isCurrent = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color titleBackgroundColor;
    Color titleTextColor;

    if (highlighted) {
      titleBackgroundColor = const Color(0xFFFA3D72); // Pinkish
      titleTextColor = Colors.white;
    } else if (isCurrent) {
      titleBackgroundColor = AppColors.currentSubsContainer; // Yellow
      titleTextColor = Colors.black; // Dark text
    } else {
      titleBackgroundColor = const Color(0xFFD7D3F0); // Light Purple
      titleTextColor = const Color(0xFF4B40A5); // Purple text
    }

    Widget cardContent = Container(
      height: 127,
      width: 118,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.whiteE9)),
      child: Column(
        children: [
          // Title Bar
          Container(
            height: 37,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
              color: titleBackgroundColor,
            ),
            child: Center(
              child: Text(
                title,
                style: highlighted
                    ? AppTextStyles.text5_14Semi
                        .copyWith(color: AppColors.white)
                    : AppTextStyles.text5_14Semi,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(duration,
              style: AppTextStyles.text4_14.copyWith(color: AppColors.black)),
          const SizedBox(height: 5),
          Text(
            price,
            style: AppTextStyles.text5_18Semi,
          ),
        ],
      ),
    );

    return GestureDetector(
      onTap: onTap,
      child: highlighted
          ? Container(
              padding: const EdgeInsets.all(2), // border thickness
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color.fromRGBO(144, 61, 129, 1),
                    Color.fromRGBO(185, 60, 126, 1),
                    Color.fromRGBO(220, 42, 117, 1),
                    Color.fromRGBO(236, 37, 111, 1),
                    Color.fromRGBO(238, 41, 100, 1),
                    Color.fromRGBO(238, 58, 85, 1),
                    Color.fromRGBO(240, 79, 71, 1)
                  ],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: cardContent,
            )
          : cardContent,
    );
  }
}
