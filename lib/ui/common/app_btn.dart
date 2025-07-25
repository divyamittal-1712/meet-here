import 'package:base_flutter/constants/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../constants/colors.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color textColor;
  final Color backColor;
  final String? iconPath; // ✅ Add optional image path
  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.textColor = Colors.white,
    this.backColor = const Color(0xFF514EA1),
    this.iconPath,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: AppTextStyles.btnStyle.copyWith(backgroundColor: WidgetStateProperty.all(backColor)),
      onPressed: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (iconPath != null) ...[
            SvgPicture.asset(iconPath!, height: 20,
              width: 20,),
            const SizedBox(width: 8),
          ],
          Text(
            text,
            style: AppTextStyles.text7_16.copyWith(color: textColor),
          ),
        ],
      ),
    );
  }
}
