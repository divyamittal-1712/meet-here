import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:flutter/material.dart';

class Benefits extends StatelessWidget {
  final IconData iconData;
  final String title;
  final String subtitle;
  const Benefits({super.key, required this.iconData, required this.title, required this.subtitle});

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
          child: Icon(iconData,color: AppColors.primaryColor,),
        ),
        SizedBox(width: 15,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextView(text: title,weight: FontWeight.w500,size: 16,),
            TextView(text: subtitle,weight: FontWeight.w400,size: 14,),
          ],
        )
      ],
    );
  }
}
