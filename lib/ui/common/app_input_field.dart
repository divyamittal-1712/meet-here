import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:flutter/material.dart';

import '../../constants/colors.dart';

class AppInputField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool isRequired;
  final int? maxLines;
  final Icon? icon;
  final String? prefixText;
  final TextStyle? textStyle;

  const AppInputField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.isRequired = false, this.maxLines,
    this.icon, this.prefixText,
    this.textStyle
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$label${isRequired ? '*' : ''}",
          style: textStyle ?? AppTextStyles.text5_14,
        ),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            suffixIcon: icon,
            prefixIcon: prefixText != null
                ? Padding(
              padding: const EdgeInsets.only(left: 12, right: 8),
              child: Text(
                prefixText!,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Color(0xFF6B7280), // similar to screenshot
                ),
              ),
            )
                : null,
            prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
            hintText: hint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16),borderSide: BorderSide(color: AppColors.whiteE9)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          ),
          maxLines: maxLines,
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
