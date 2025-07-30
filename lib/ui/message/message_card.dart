import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/ui/people%20at%20venue/chat_icon.dart';
import 'package:flutter/material.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../people at venue/people_at_venue.dart';

enum MessageStatus { accepted, cancelled, pending }

class MessageCard extends StatelessWidget {
  final String name;
  final int age;
  final String prompt;
  final MessageStatus status;
  final String seenText;
  final bool isReceived;
  final VoidCallback onPressed;
  final bool isMessage;

  const MessageCard({
    super.key,
    required this.name,
    required this.age,
    required this.prompt,
    required this.status,
    required this.seenText,
    this.isReceived = false, required this.onPressed, required this.isMessage,
  });

  Color _getStatusColor() {
    switch (status) {
      case MessageStatus.accepted:
        return AppColors.greenColor;
      case MessageStatus.cancelled:
        return AppColors.redColor2;
      case MessageStatus.pending:
        return AppColors.yellowColor;
    }
  }

  String _getStatusText() {
    switch (status) {
      case MessageStatus.accepted:
        return "ACCEPTED";
      case MessageStatus.cancelled:
        return "CANCELLED";
      case MessageStatus.pending:
        return "PENDING";
    }
  }

  Icon _getStatusIcon() {
    switch (status) {
      case MessageStatus.accepted:
        return const Icon(Icons.thumb_up_outlined, color: Colors.white, size: 16);
      case MessageStatus.cancelled:
        return const Icon(Icons.thumb_down_outlined, color: Colors.white, size: 16);
      case MessageStatus.pending:
        return const Icon(Icons.hourglass_empty, color: Colors.white, size: 16);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: status == MessageStatus.cancelled ? 0.5 : 1.0,
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          height: 135,
          width: 370,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: isReceived ? AppColors.primaryColor : AppColors.whiteE9,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                Stack(

                  children: [
                    ClipOval(
                      child: Image.asset(
                        "assets/images/one.jpg",
                        height: 36,
                        width: 36,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      right: 4,
                      bottom: 2,
                      child: Container(
                        height: 7,
                        width: 7,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.greenColor,
                          border: Border.all(color: AppColors.whiteE9, width: 1),
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(width: 10),

                // Expanded Text Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "$name, $age",
                        style: AppTextStyles.text7_16.copyWith(color: AppColors.black),
                        // weight: FontWeight.w700,
                        // size: 16,
                        // color: isReceived ? Colors.white : AppColors.black,
                      ),
                      const SizedBox(height: 5),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        height: 26,
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width * 0.6, // Optional cap
                          minWidth: 50, // Optional minimum width
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(41),
                        ),
                        child: IntrinsicWidth(
                          child: Center(
                            child: Text(
                              prompt,
                              style: AppTextStyles.text5_12.copyWith(color: AppColors.black),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Status or Cancel Button based on isReceived
                      isReceived
                          ? Row(
                        children: [
                          // Accept Button
                          GestureDetector(
                            onTap: () {
                              // Handle accept
                            },
                            child: Container(
                              height: 36,
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: AppColors.greenColor,
                                borderRadius: BorderRadius.circular(22),
                              ),
                              child: Row(
                                children:  [
                                  SvgPicture.asset("assets/svgIcon/like.svg"),
                                  SizedBox(width: 5),
                                  Text(
                                    "ACCEPT",
                                    style: AppTextStyles.text7_12
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),

                          // Cancel Button
                          GestureDetector(
                            onTap: () {
                              // Handle cancel
                            },
                            child: Container(
                              height: 36,
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: AppColors.redColor2,
                                borderRadius: BorderRadius.circular(22),
                              ),
                              child: Row(
                                children: const [
                                  Icon(Icons.thumb_down_outlined, color: Colors.white, size: 16),
                                  SizedBox(width: 5),
                                  Text(
                                    "CANCEL",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      )

                          : Container(
                        height: 36,
                        width: 109,
                        decoration: BoxDecoration(
                          color: _getStatusColor(),
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _getStatusIcon(),
                            const SizedBox(width: 5),
                            TextView(
                              text: _getStatusText(),
                              size: 12,
                              color: AppColors.white,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 10),

                // Seen & Notification
                Column(
                  children: [
                    Text(
                      seenText,
                      // color: isReceived ? Colors.white : AppColors.gray80,
                      style: AppTextStyles.text5_12.copyWith(color: isReceived?AppColors.white:AppColors.gray80),
                    ),
                    SizedBox(height: 45,),
                    ChatNotificationIcon(
                      height: 34,
                      width: 34,
                      color: AppColors.grayD7,
                      bubbleHeight: 10,
                      bubbleWidth: 10,
                      onTap: (){},
                      isMessage: isMessage,
                    ),

                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
