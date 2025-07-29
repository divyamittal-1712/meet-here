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
    this.textStyle
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: AppTextStyles.btnStyle.copyWith(backgroundColor: WidgetStateProperty.all(backColor),
        minimumSize: WidgetStateProperty.all(Size.fromHeight(height)), // ✅ height

      ),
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
            style: textStyle ?? AppTextStyles.text7_16.copyWith(color: textColor),
          ),
        ],
    ));
    // final boo
    // l isEnabled = onPressed != null;
    //
    // return SizedBox(
    //   height: height,
    //   width: width,
    //   child: ElevatedButton(
    //     onPressed: onPressed,
    //     style: ElevatedButton.styleFrom(
    //       backgroundColor: isEnabled ? backColor : const Color(0xFFF1F1F1),
    //       foregroundColor: isEnabled ? textColor : const Color(0xFF9E9E9E),
    //       elevation: 0,
    //       shape: RoundedRectangleBorder(
    //         borderRadius: BorderRadius.circular(100),
    //       ),
    //     ),
    //     child: Row(
    //       mainAxisSize: MainAxisSize.min,
    //       mainAxisAlignment: MainAxisAlignment.center,
    //       children: [
    //         if (iconPath != null) ...[
    //           SvgPicture.asset(
    //             iconPath!,
    //             height: 20,
    //             width: 20,
    //             colorFilter: ColorFilter.mode(
    //               isEnabled ? textColor : const Color(0xFF9E9E9E),
    //               BlendMode.srcIn,
    //             ),
    //           ),
    //           const SizedBox(width: 8),
    //         ],
    //         Text(
    //           text,
    //           style: AppTextStyles.text7_16.copyWith(
    //             color: isEnabled ? textColor : const Color(0xFF9E9E9E),
    //           ),
    //         ),
    //       ],
    //     ),
    //   ),
    // );
  }
}

