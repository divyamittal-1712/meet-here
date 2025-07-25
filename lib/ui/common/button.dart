import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  final String title;
  final VoidCallback onClick;
  final Color color;
  final Color textColor;
  final String? fontFamily;
  final double? fontSize;
  final FontWeight fontWeight;
  final double height;
  final double width;
  const Button(
      {required this.title,
      required this.onClick,
      this.color = Colors.black,
      this.textColor = Colors.white,
      this.fontFamily,
      this.fontSize,
      this.fontWeight = FontWeight.w600,
      required this.height,
      required this.width,
      Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // return SizedBox(
    //   height: 37,
    //   width: 160,
    //   child: ElevatedButton(
    //     style: ButtonStyle(
    //         backgroundColor: MaterialStateProperty.all<Color>(color),
    //         minimumSize:
    //             MaterialStateProperty.all<Size>(const Size.fromHeight(50)),
    //         shape: MaterialStateProperty.all<RoundedRectangleBorder>(
    //           RoundedRectangleBorder(
    //             borderRadius: BorderRadius.circular(46),
    //           ),
    //         )),
    //     onPressed: () {
    //       onClick();
    //     },
    //     child: Text(
    //       title,
    //       style: TextStyle(
    //           fontFamily: fontFamily ?? "Poppins_Reg",
    //           fontSize: fontSize ?? 16,
    //           color: textColor,
    //           fontWeight: fontWeight),
    //     ),
    //   ),
    // );
    return GestureDetector(
      onTap: onClick,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(46),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
                fontSize: fontSize,
                fontWeight: fontWeight,
                fontFamily: fontFamily,
                color: textColor),
          ),
        ),
      ),
    );
  }
}
