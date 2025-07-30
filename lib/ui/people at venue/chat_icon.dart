import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ChatNotificationIcon extends StatelessWidget {
  final double height;
  final double width;
  final double bubbleWidth;
  final double bubbleHeight;
  final Color color;
  final VoidCallback onTap;
  final bool isMessage;

  const ChatNotificationIcon(
      {super.key,
        required this.height,
        required this.width,
        required this.color,
        required this.bubbleWidth,
        required this.bubbleHeight,
        this.isMessage=false,
        required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Center(
                child: SvgPicture.asset("assets/svgIcon/message.svg")
              ),
              isMessage? Positioned(
                top: 4,
                right: 4,
                child: Container(
                  width: bubbleWidth,
                  height: bubbleHeight,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [
                      Color.fromRGBO(144, 61, 129, 1),
                      Color.fromRGBO(185, 60, 126, 1),
                      Color.fromRGBO(220, 42, 117, 1),
                      Color.fromRGBO(236, 37, 111, 1),
                      Color.fromRGBO(238, 41, 100, 1),
                      Color.fromRGBO(238, 58, 85, 1),
                      Color.fromRGBO(240, 79, 71, 1),
                    ]),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                ),
              ):SizedBox(),
            ],
          ),
        ),
      ),
    );
  }
}