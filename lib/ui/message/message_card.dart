// import 'package:base_flutter/constants/app_text_style.dart';
// import 'package:base_flutter/ui/people%20at%20venue/chat_icon.dart';
// import 'package:flutter/material.dart';
// import 'package:base_flutter/constants/colors.dart';
// import 'package:base_flutter/ui/common/text_view.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import '../people at venue/people_at_venue.dart';
//
// enum MessageStatus { accepted, cancelled, pending }
//
// class MessageCard extends StatelessWidget {
//   final String name;
//   final int age;
//   final String prompt;
//   final MessageStatus status;
//   final String seenText;
//   final bool isReceived;
//   final VoidCallback onPressed;
//   final bool isMessage;
//
//   const MessageCard({
//     super.key,
//     required this.name,
//     required this.age,
//     required this.prompt,
//     required this.status,
//     required this.seenText,
//     this.isReceived = false, required this.onPressed, required this.isMessage,
//   });
//
//   Color _getStatusColor() {
//     switch (status) {
//       case MessageStatus.accepted:
//         return AppColors.greenColor;
//       case MessageStatus.cancelled:
//         return AppColors.redColor2;
//       case MessageStatus.pending:
//         return AppColors.yellowColor;
//     }
//   }
//
//   String _getStatusText() {
//     switch (status) {
//       case MessageStatus.accepted:
//         return "ACCEPTED";
//       case MessageStatus.cancelled:
//         return "CANCELLED";
//       case MessageStatus.pending:
//         return "PENDING";
//     }
//   }
//
//   Icon _getStatusIcon() {
//     switch (status) {
//       case MessageStatus.accepted:
//         return const Icon(Icons.thumb_up_outlined, color: Colors.white, size: 16);
//       case MessageStatus.cancelled:
//         return const Icon(Icons.thumb_down_outlined, color: Colors.white, size: 16);
//       case MessageStatus.pending:
//         return const Icon(Icons.hourglass_empty, color: Colors.white, size: 16);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Opacity(
//       opacity: status == MessageStatus.cancelled ? 0.5 : 1.0,
//       child: GestureDetector(
//         onTap: onPressed,
//         child: Container(
//           height: 135,
//           width: 370,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(8),
//             color: isReceived ? AppColors.primaryColor : AppColors.whiteE9,
//           ),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Avatar
//                 Stack(
//
//                   children: [
//                     ClipOval(
//                       child: Image.asset(
//                         "assets/images/one.jpg",
//                         height: 36,
//                         width: 36,
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                     Positioned(
//                       right: 4,
//                       bottom: 2,
//                       child: Container(
//                         height: 7,
//                         width: 7,
//                         decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: AppColors.greenColor,
//                           border: Border.all(color: AppColors.whiteE9, width: 1),
//                         ),
//                       ),
//                     )
//                   ],
//                 ),
//                 const SizedBox(width: 10),
//
//                 // Expanded Text Info
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         "$name, $age",
//                         style: AppTextStyles.text7_16.copyWith(color: AppColors.black),
//                         // weight: FontWeight.w700,
//                         // size: 16,
//                         // color: isReceived ? Colors.white : AppColors.black,
//                       ),
//                       const SizedBox(height: 5),
//                       Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 12),
//                         height: 26,
//                         constraints: BoxConstraints(
//                           maxWidth: MediaQuery.of(context).size.width * 0.6, // Optional cap
//                           minWidth: 50, // Optional minimum width
//                         ),
//                         decoration: BoxDecoration(
//                           color: AppColors.white,
//                           borderRadius: BorderRadius.circular(41),
//                         ),
//                         child: IntrinsicWidth(
//                           child: Center(
//                             child: Text(
//                               prompt,
//                               style: AppTextStyles.text5_12.copyWith(color: AppColors.black),
//                               overflow: TextOverflow.ellipsis,
//                               maxLines: 1,
//                             ),
//                           ),
//                         ),
//                       ),
//
//                       const SizedBox(height: 10),
//
//                       // Status or Cancel Button based on isReceived
//                       isReceived
//                           ? Row(
//                         children: [
//                           // Accept Button
//                           GestureDetector(
//                             onTap: () {
//                               // Handle accept
//                             },
//                             child: Container(
//                               height: 36,
//                               padding: const EdgeInsets.symmetric(horizontal: 12),
//                               decoration: BoxDecoration(
//                                 color: AppColors.greenColor,
//                                 borderRadius: BorderRadius.circular(22),
//                               ),
//                               child: Row(
//                                 children:  [
//                                   SvgPicture.asset("assets/svgIcon/like.svg"),
//                                   SizedBox(width: 5),
//                                   Text(
//                                     "ACCEPT",
//                                     style: AppTextStyles.text7_12
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 10),
//
//                           // Cancel Button
//                           GestureDetector(
//                             onTap: () {
//                               // Handle cancel
//                             },
//                             child: Container(
//                               height: 36,
//                               padding: const EdgeInsets.symmetric(horizontal: 12),
//                               decoration: BoxDecoration(
//                                 color: AppColors.redColor2,
//                                 borderRadius: BorderRadius.circular(22),
//                               ),
//                               child: Row(
//                                 children: const [
//                                   Icon(Icons.thumb_down_outlined, color: Colors.white, size: 16),
//                                   SizedBox(width: 5),
//                                   Text(
//                                     "CANCEL",
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       )
//
//                           : Container(
//                         height: 36,
//                         width: 109,
//                         decoration: BoxDecoration(
//                           color: _getStatusColor(),
//                           borderRadius: BorderRadius.circular(22),
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             _getStatusIcon(),
//                             const SizedBox(width: 5),
//                             TextView(
//                               text: _getStatusText(),
//                               size: 12,
//                               color: AppColors.white,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 const SizedBox(width: 10),
//
//                 // Seen & Notification
//                 Column(
//                   children: [
//                     Text(
//                       seenText,
//                       // color: isReceived ? Colors.white : AppColors.gray80,
//                       style: AppTextStyles.text5_12.copyWith(color: isReceived?AppColors.white:AppColors.gray80),
//                     ),
//                     SizedBox(height: 45,),
//                     ChatNotificationIcon(
//                       height: 34,
//                       width: 34,
//                       color: AppColors.grayD7,
//                       bubbleHeight: 10,
//                       bubbleWidth: 10,
//                       onTap: (){},
//                       isMessage: isMessage,
//                     ),
//
//                   ],
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';

enum MessageStatus { pending, accepted, cancelled }

class MessageCard extends StatelessWidget {
  final String name;
  final int age;
  final String prompt;
  final MessageStatus status;
  final String seenText;
  final bool isMessage;
  final VoidCallback onPressed;
  final bool showActionButtons;
  final VoidCallback? onAccept;
  final VoidCallback? onCancel;
  final String profileImage;

  const MessageCard({
    Key? key,
    required this.name,
    required this.age,
    required this.prompt,
    required this.status,
    required this.seenText,
    required this.isMessage,
    required this.onPressed,
    this.showActionButtons = false,
    this.onAccept,
    this.onCancel, required this.profileImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _getBackgroundColor(),
          borderRadius: BorderRadius.circular(12),
          border: showActionButtons && status == MessageStatus.pending
              ? Border.all(color: AppColors.primaryColor, width: 1.5)
              : null,
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile image
                ClipOval(
                  child:  Image.network(
                    profileImage,
                    height: 48,
                    width: 48,
                    fit: BoxFit.cover,
                    errorBuilder: (context,error,stackTrace){
                      return Image.asset("assets/images/one.jpg",height: 48,width: 48,fit: BoxFit.cover,);
                    },
                  ),
                ),
                const SizedBox(width: 12),

                // Name, age and message
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "$name, $age",
                        style: AppTextStyles.text7_16.copyWith(
                          fontWeight: FontWeight.w600,
                          color: showActionButtons && status == MessageStatus.pending
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 26,
                        // constraints: const BoxConstraints(maxWidth: 150),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(41),
                        ),
                        child: Text(
                          prompt,
                          overflow: TextOverflow.ellipsis, // Show ... if text is too long
                          maxLines: 1,
                          style: AppTextStyles.text5_12.copyWith(
                            color: AppColors.black,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (showActionButtons && status == MessageStatus.pending)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: onAccept,
                                child: Container(
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color: AppColors.greenColor,
                                    borderRadius: BorderRadius.circular(22),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                        "assets/svgIcon/like.svg",

                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        "ACCEPT",
                                        style: AppTextStyles.text7_12SatoshiBold.copyWith(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 2,),
                            Expanded(
                              child: GestureDetector(
                                onTap: onCancel,
                                child: Container(
                                  height: 36,
                                  width: 90,
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                        "assets/svgIcon/close.svg",

                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        "CANCEL",
                                        style: AppTextStyles.text7_12SatoshiBold.copyWith(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      else
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: _getStatusColor(),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.asset(
                                    _getStatusIcon(),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    _getStatusText(),
                                    style: AppTextStyles.text7_12SatoshiBold.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          ],
                        ),
                    ],
                  ),
                ),

                // Seen/Delivered text


                // if (isMessage) ...[
                //   const SizedBox(width: 8),
                //   SvgPicture.asset(
                //     "assets/svgIcon/message.svg",
                //     color: Colors.grey[600],
                //   ),
                // ],
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      seenText,
                      style: AppTextStyles.text4_12.copyWith(
                        color: showActionButtons && status == MessageStatus.pending
                            ? AppColors.white
                            : Colors.grey[500],
                      ),
                    ),

                      SizedBox(height: 50,),
                      Container(
                        height: 34,
                        width: 34,
                        decoration: BoxDecoration(
                          color: AppColors.grayD7,
                          shape: BoxShape.circle
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Stack(
                            children: [
                              SvgPicture.asset(
                                "assets/svgIcon/message.svg",
                              ),
                              if(isMessage)
                                Positioned(
                                right: 0,
                                    bottom: 12,
                                    child: SvgPicture.asset("assets/svgIcon/message_circle.svg")),
                            ],
                          ),
                        ),
                      ),


                  ],
                ),
              ],
            ),



            // Status or Action buttons

          ],
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    if (showActionButtons && status == MessageStatus.pending) {
      return AppColors.primaryColor;
    }
    return AppColors.whiteE9;
  }

  Color _getStatusColor() {
    switch (status) {
      case MessageStatus.accepted:
        return AppColors.greenColor;
      case MessageStatus.pending:
        return Colors.orange;
      case  MessageStatus.cancelled:
        return AppColors.redCancelColor;
    }
  }

  String _getStatusIcon() {
    switch (status) {
      case MessageStatus.accepted:
        return "assets/svgIcon/like.svg";
      case MessageStatus.pending:
        return "assets/svgIcon/timer.svg";
      case MessageStatus.cancelled:
        return "assets/svgIcon/close.svg";
    }
  }

  String _getStatusText() {
    switch (status) {
      case MessageStatus.accepted:
        return "ACCEPTED";
      case MessageStatus.pending:
        return "PENDING";
      case MessageStatus.cancelled:
        return "CANCELLED";
    }
  }
}