import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

enum TypeFace { normal, bold, medium, semiBold }

class TextView extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  final FontWeight weight;
  final TypeFace typeFace;
  final TextAlign textAlign;
  final TextDecoration? style;

  const TextView(
      {required this.text,
      this.color = Colors.black,
      this.size = 22,
      this.weight = FontWeight.w500,
      this.typeFace = TypeFace.normal,
      this.textAlign = TextAlign.start,
      Key? key,
      this.style})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        textAlign: textAlign,
        style: TextStyle(
            fontFamily: getFontFamily(),
            fontSize: size,
            fontWeight: weight,
            color: color,
            decoration: style));
  }

  String getFontFamily() {
    switch (typeFace) {
      case TypeFace.normal:
      case TypeFace.medium:
      case TypeFace.bold:
      case TypeFace.semiBold:
        return "SFPro"; // Unified font family for all cases
    }
  }
}
