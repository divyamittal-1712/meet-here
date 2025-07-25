import 'package:flutter/material.dart';

import 'colors.dart';
import 'dimens.dart';

class AppTextStyles {
  static TextStyle  text7_24 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    fontFamily: "Sf_Pro_Text_Bold",
    color: AppColors.white,
  );
  static TextStyle  text7_16 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    fontFamily: "Sf_Pro_Text_Bold",
    color: AppColors.white,
  );
  static TextStyle  text7_40 = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w700,
    fontFamily: "Sf_Pro_Text_Bold",
    color: AppColors.white,
  );
  static TextStyle  text7_18 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    fontFamily: "Sf_Pro_Text_Medium",
    color: AppColors.white,
  );
  static TextStyle  text5_18 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    fontFamily: "Sf_Pro_Text_Medium",
    color: AppColors.white,
  );


  static ButtonStyle btnStyle = ElevatedButton.styleFrom(
    // elevation: 4,
    backgroundColor: AppColors.primaryColor,
    // shadowColor: Colors.grey,
    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(44),
    ),
    // Your custom text style
  );
}