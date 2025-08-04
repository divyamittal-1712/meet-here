import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import '../../constants/app_text_style.dart';
import '../../constants/colors.dart';

InputDecoration commonInputDecoration({
  required String hintText,
  Color? fillColor,
  Color? borderColor,
  TextStyle? hintStyle,
  TextStyle? errorStyle,
  EdgeInsetsGeometry? contentPadding,
}) {
  return InputDecoration(
    hintText: hintText,
    hintStyle: hintStyle ??
        AppTextStyles.text4_14.copyWith(color: AppColors.gray80),
    filled: true,
    fillColor: fillColor ?? AppColors.white,
    contentPadding: contentPadding ??
        const EdgeInsets.only(top: 14, bottom: 14, left: 1, right: 14),
    border: OutlineInputBorder(
      borderSide: BorderSide(color: borderColor ?? AppColors.listTileColor, width: 2),
      borderRadius: BorderRadius.circular(16),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: borderColor ?? AppColors.whiteE9, width: 1),
      borderRadius: BorderRadius.circular(16),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: borderColor ?? AppColors.whiteE9, width: 1),
      borderRadius: BorderRadius.circular(16),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.errorColor, width: 1),
      borderRadius: BorderRadius.circular(16),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.errorColor, width: 1.5),
      borderRadius: BorderRadius.circular(16),
    ),
    errorStyle: errorStyle ??
        AppTextStyles.text4_13.copyWith(color: AppColors.errorColor),
  );
}

InputDecoration commonInputDecorationText(
    {required String hintText, bool hasError = false, showIcon = false,Color? fillColor,}) {
  return InputDecoration(
      hintText: hintText,
      // hintStyle:
      //     AppTextStyles.textStyleW4.copyWith(color: AppColors.wordCountTxt),
      filled: true,
      fillColor: fillColor ?? AppColors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(
            color: hasError ? AppColors.errorColor : AppColors.whiteE9,
            width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(
            color: hasError ? AppColors.errorColor : AppColors.whiteE9,
            width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.whiteE9, width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(
            color: hasError ? AppColors.errorColor : AppColors.whiteE9,
            width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(
            color: hasError ? AppColors.errorColor : AppColors.whiteE9,
            width: 1.5),
      ),
      errorStyle:
          AppTextStyles.text4_13.copyWith(color: AppColors.errorColor),
      suffixIcon: showIcon ? Icon(Icons.calendar_today) : SizedBox.shrink());
}

DropdownStyleData dropdownStyleData() {
  return DropdownStyleData(
    maxHeight: 200,
    decoration: BoxDecoration(
      color: AppColors.white, // background of dropdown menu
      borderRadius: BorderRadius.circular(8), // dropdown radius
      border: Border.all(color: AppColors.whiteE9),
    ),
    elevation: 2,
  );
}
