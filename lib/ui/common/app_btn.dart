// ignore_for_file: unused_local_variable

import 'package:base_flutter/constants/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppButton extends StatelessWidget {
  final double height;
  final double? width;
  final String text;
  final VoidCallback? onPressed;
  final Color textColor;
  final Color backColor;
  final String? iconPath;
  final TextStyle? textStyle;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.textColor = Colors.white,
    this.backColor = const Color(0xFF514EA1),
    this.iconPath,
    this.height = 46,
    this.width,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = onPressed != null;

    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: AppTextStyles.btnStyle.copyWith(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return backColor.withOpacity(0.3); // 💡 Light shade
            }
            return backColor;
          }),
          foregroundColor: WidgetStateProperty.all(Colors.transparent),
          minimumSize: WidgetStateProperty.all(Size.fromHeight(height)),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100),
            ),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconPath != null)
              SvgPicture.asset(
                iconPath!,
                // height: 20,
                // width: 20,
                // colorFilter: ColorFilter.mode(
                //   isEnabled ? textColor : textColor.withOpacity(0.5),
                //   BlendMode.srcIn,
                // ),
              ),
            if (iconPath != null) const SizedBox(width: 8),
            Text(
              text,
              style: textStyle ??
                  AppTextStyles.text7_16.copyWith(
                    color: textColor,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
