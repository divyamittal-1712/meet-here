import 'package:flutter/material.dart';

import 'colors.dart';
import 'dimens.dart';

class AppTextStyles {
  static TextStyle text7_24 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    fontFamily: "Sf_Pro_Text_Bold",
    color: AppColors.white,
  );
  static TextStyle text7_22 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    fontFamily: "Sf_Pro_Text_Bold",
    color: AppColors.black33,
  );
  static TextStyle text7_16 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    fontFamily: "Sf_Pro_Text_Bold",
    color: AppColors.white,
  );static TextStyle text7_14 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    fontFamily: "Sf_Pro_Text_Bold",
    color: AppColors.primaryColor,
  );
  static TextStyle text7_40 = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w700,
    fontFamily: "Sf_Pro_Text_Bold",
    color: AppColors.white,
  );
  static TextStyle text7_18 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    fontFamily: "Sf_Pro_Text_Medium",
    color: AppColors.white,
  );
  static TextStyle text5_12 = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    fontFamily: "Sf_Pro_Text_Medium",
    color: AppColors.grayAF,
  );
  static TextStyle text5_18 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    fontFamily: "Sf_Pro_Text_Medium",
    color: AppColors.white,
  );
  static TextStyle text5_14 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    fontFamily: "Sf_Pro_Text_Medium",
    color: AppColors.black33,
  );
  static TextStyle text6_14 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    fontFamily: "Sf_Pro_Text_Semi_Bold",
    color: AppColors.white,
  );
  static TextStyle text4_13 = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    fontFamily: "Sf_Pro_Text_Regular",
    color: AppColors.gray80,
  );static TextStyle text4_14 = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    fontFamily: "Sf_Pro_Text_Regular",
    color: AppColors.primaryColor,
  );
  static TextStyle text4_16 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    fontFamily: "Sf_Pro_Text_Regular",
    color: AppColors.grayAF,
  );

  static ButtonStyle btnStyle = ElevatedButton.styleFrom(
    // elevation: 4,
    backgroundColor: AppColors.primaryColor,
    // shadowColor: Colors.grey,
    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(44),
      // side: BorderSide(color:   Colors.grey.shade300),
    ),
    // Your custom text style
  );
}
