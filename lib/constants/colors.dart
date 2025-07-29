import 'package:flutter/material.dart';

const labelColor = Color(0xFFCBCBCB);
const textFieldBorderColor = Color(0xFFEBEBEB);
const appBgColor = Color(0xFFFBFBFB);
const textFieldBgColor = Color(0xFFF9F9F9);
const pinBorderColor = Color(0xFFBDBDBD);
const secondaryTextColor = Color(0xFF696969);
const actionTextColor = Color(0xFF585858);
const cardBgColorPrimary = Color(0xFFFDFDFD);
const color6C = Color(0xFF6C6C6C);
const color63 = Color(0xFF636363);
const colorEA = Color(0xFFEAEAEA);
const color00 = Color(0x20000000);
const colorF3 = Color(0xFFF3F3F3);
const colorFD = Color(0xFFFDFDFD);
const colorF7 = Color(0xFFF7F7F7);
const colorF8 = Color(0x6B7280C4);
const redF6 = Color(0x99F9E5EF);


class AppColors {
  static Color white = hexToColor('#FFFFFF');
  static Color primaryColor = hexToColor('#514EA1');
  static Color black33 = hexToColor('#333333');
  static Color gray80 = hexToColor('#6B7280');
  static Color whiteE9 = hexToColor('#D5D5E9');
  static Color black37 = hexToColor('#1F2937');
  static Color grayAF = hexToColor('#9CA3AF');
  static Color black = hexToColor('#000000');
  static Color pink7A = hexToColor('#D3277A');
  static Color blueF3 = hexToColor('#EAE9F3');
  static Color redF5 = hexToColor('#FBEFF5');
  static Color whiteEB = hexToColor('#E5E7EB');
  static Color gradient81 = hexToColor('#903D81');
  static Color gradient7E = hexToColor('#B93C7E');
  static Color gradient75 = hexToColor('#DC2A75');
  static Color gradient6F = hexToColor('#EC256F');
  static Color gradient64 = hexToColor('#EE2964');
  static Color gradient55 = hexToColor('#EE3A55');
  static Color gradient47 = hexToColor('#F04F47');
}

Color hexToColor(String hex) {
  assert(RegExp(r'^#([0-9a-fA-F]{6})|([0-9a-fA-F]{8})$').hasMatch(hex));

  return Color(int.parse(hex.substring(1), radix: 16) +
      (hex.length == 7 ? 0xFF000000 : 0x00000000));
}