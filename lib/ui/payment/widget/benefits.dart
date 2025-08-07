import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Benefits extends StatelessWidget {
  final SvgPicture image;
  final String title;
  final String subtitle;
  const Benefits(
      {super.key,
      required this.image,
      required this.title,
      required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 54,
          width: 54,
          decoration: BoxDecoration(
            color: AppColors.listTileColor,
            shape: BoxShape.circle,
          ),
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: image,
          ),
        ),
        SizedBox(
          width: 15,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style:
                  AppTextStyles.text5_16Semi.copyWith(color: AppColors.black),
            ),
            Text(
              subtitle,
              style: AppTextStyles.text4_14.copyWith(color: AppColors.black),
            ),
          ],
        )
      ],
    );
  }
}
