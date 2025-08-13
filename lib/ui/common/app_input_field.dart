import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:flutter/material.dart';

class AppInputField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool isRequired;
  final int? maxLines;
  final Widget? suffix;
  final String? prefixText;
  final TextStyle? textStyle;
  final String? suffixText;
  final String? Function(String?)? validator; // ✅ added validator
  final VoidCallback? onTap;
  final bool readonly;
  const AppInputField({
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
    this.validator,
    this.onTap, // ✅ added
    this.readonly = false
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
          readOnly: readonly,
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines ?? 1,
          validator: validator, // ✅ used here
          decoration: InputDecoration(
            suffixIcon: (suffix != null || suffixText != null)
                ? Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (suffix != null) suffix!,
                        if (suffixText != null)
                          Padding(
                            padding: const EdgeInsets.only(left: 4),
                            child: GestureDetector(
                              onTap: onTap,
                              child: Text(
                                suffixText!,
                                style: AppTextStyles.text5_16
                                    .copyWith(color: AppColors.primaryColor),
                              ),
                            ),
                          ),
                      ],
                    ),
                  )
                : null,
            prefixIcon: prefixText != null
                ? Padding(
                    padding: const EdgeInsets.only(left: 12, right: 8),
                    child: Text(
                      prefixText!,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  )
                : null,
            prefixIconConstraints:
                const BoxConstraints(minWidth: 0, minHeight: 0),
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: AppColors.whiteE9),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
