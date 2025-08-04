import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:flutter/material.dart';

import 'input_error.dart';

class AppTextFromField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool isRequired;
  final int? maxLines;
  final Widget? suffix; // Can be Icon, SvgPicture, etc.
  final String? prefixText;
  final TextStyle? textStyle;
  final String? suffixText;
  final ValueChanged<String>? onChanged;

  const AppTextFromField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.isRequired = false,
    this.maxLines,
    this.suffix,
    this.prefixText,
    this.textStyle,
    this.suffixText,
    this.onChanged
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
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          style: AppTextStyles.text7_14.copyWith(color: AppColors.black33),
          decoration: commonInputDecoration(
              hintText: hint,
              contentPadding: EdgeInsets.symmetric(
                  vertical: 16, horizontal: 16),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Task description is required';
            }
            return null;
          },
          onChanged: onChanged,
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
