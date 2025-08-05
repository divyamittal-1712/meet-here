// import 'package:base_flutter/base/base_state.dart';
// import 'package:base_flutter/constants/app_text_style.dart';
// import 'package:base_flutter/constants/colors.dart';
// import 'package:base_flutter/helpers/page_identifier.dart';
// import 'package:base_flutter/ui/common/app_bar_widget.dart';
// import 'package:base_flutter/ui/common/app_input_field.dart';
// import 'package:base_flutter/ui/common/text_view.dart';
// import 'package:base_flutter/ui/message/filter.dart';
// import 'package:base_flutter/ui/message/message_card.dart';
// import 'package:base_flutter/ui/message/navigator/message_navigator.dart';
// import 'package:base_flutter/ui/message/vm/message_view_model.dart';
// import 'package:base_flutter/ui/people%20at%20venue/people_at_venue.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// class Message extends StatefulWidget {
//   const Message({super.key});
//
//   @override
//   State<Message> createState() => _MessageState();
// }
//
// class _MessageState extends BaseState<Message,MessageViewModel> implements MessageNavigator {
//   int selectedTab = 0;
//   int customMessageCount=2;
//   Color _getCardBackground(int tabIndex) {
//     return tabIndex == 0
//         ? AppColors.whiteE9
//         : AppColors.primaryColor.withOpacity(0.1);
//   }
//
//   final messageController = TextEditingController();
//
//   void showChatBottomSheet(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
//       ),
//       builder: (context) {
//         final mediaQuery = MediaQuery.of(context);
//         return Padding(
//           padding: MediaQuery.of(context).viewInsets,
//           child: Container(
//             height: mediaQuery.size.height * 0.6,
//             padding: const EdgeInsets.all(16),
//             decoration: const BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Center(
//                   child: Container(
//                     height: 5,
//                     width: 66,
//                     decoration: BoxDecoration(
//                       color: AppColors.grayD9,
//                     ),
//                   ),
//                 ),
//
//                 SizedBox(
//                   height: 20,
//                 ),
//                 // Title
//                 Text(
//                   "SOPHIE’s CONVERSATION",
//                   style: AppTextStyles.text5_20,
//                 ),
//                 const SizedBox(height: 20),
//
//                 // First message (sent)
//                 Align(
//                   alignment: Alignment.centerRight,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       ClipOval(
//                         child: Image.asset(
//                           "assets/images/one.jpg",
//                           height: 32,
//                           width: 32,
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                       SizedBox(
//                         width: 5,
//                       ),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 8, horizontal: 12),
//                         decoration: BoxDecoration(
//                           color: Colors.grey[200],
//                           borderRadius: BorderRadius.circular(41),
//                         ),
//                         child: Text(
//                           "Meet me at the bar!",
//                           style: AppTextStyles.text5_16Satoshi,
//                         ),
//                       ),
//                       SizedBox(
//                         width: 5,
//                       ),
//                       Text(
//                         "14:30",
//                         style: AppTextStyles.text4_12,
//                       )
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//
//                 // Accepted status
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     ClipOval(
//                       child: Image.asset(
//                         "assets/images/one.jpg",
//                         height: 32,
//                         width: 32,
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         Container(
//                           height: 36,
//                           width: 106,
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 4),
//                           decoration: BoxDecoration(
//                             color: AppColors.greenColor,
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               SvgPicture.asset("assets/svgIcon/like.svg"),
//                               SizedBox(width: 3,),
//                               Text(
//                                 "ACCEPTED",
//                                 style: AppTextStyles.text7_12SatoshiBold,
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         Container(
//                           height: 110,
//                           width: 292,
//                           decoration: BoxDecoration(
//                             color: Colors.grey[200],
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 10, vertical: 10),
//                             child: Text(
//
//                                   "I can’t able to find you at the bar, where are you?\nI am right here sitting at the fourth seat from the entry of restaurant",
//                               style: AppTextStyles.text5_16Satoshi,
//                             ),
//                           ),
//                         ),
//                         SizedBox(
//                           height: 5,
//                         ),
//                         Text(
//                           "Now",
//                           style: AppTextStyles.text4_12,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//                 SizedBox(
//                   height: 110,
//                 ),
//                 customMessageCount>1?Text("You have consume your one message, you can not send more messages.",style: AppTextStyles.text5_14.copyWith(color: AppColors.gray83
//                 ),textAlign: TextAlign.center,): AppInputField(
//                   label: "",
//                   hint: "Send Message",
//                   controller: messageController,
//                   suffix: SvgPicture.asset("assets/svgIcon/send.svg"),
//                   suffixText: "Send",
//                 )
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//   @override
//   AppBarWidget? buildAppBar() {
//     return null;
//   }
//   @override
//   Widget buildBody() {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         centerTitle: true,
//         elevation: 0,
//         leading: Padding(
//           padding: const EdgeInsets.only(left: 16),
//           child: GestureDetector(
//             onTap: () => Navigator.pop(context),
//             child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg")
//           ),
//         ),
//         title: Text(
//           "ALL MESSAGES",
//           style: AppTextStyles.text5_20,
//
//         ),
//         actions: [IconButton(onPressed: () {}, icon: Icon(Icons.more_horiz))],
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(height: 20,),
//               SegmentedFilter(),
//               SizedBox(
//                 height: 15,
//               ),
//               Text(
//                 "3 Interactions",
//                 style: AppTextStyles.text7_14.copyWith(color: AppColors.black),
//               ),
//               SizedBox(
//                 height: 10,
//               ),
//               MessageCard(
//                 name: "Sophie",
//                 age: 24,
//                 prompt: "Meet me at the bar!",
//                 status: MessageStatus.accepted,
//                 // Change to .pending or .cancelled
//                 seenText: "Seen",
//                 isMessage: true,
//                 onPressed: () {
//                   showChatBottomSheet(context);
//                 },
//               ),
//               SizedBox(
//                 height: 10,
//               ),
//               MessageCard(
//                 name: "Marie Thomas",
//                 age: 26,
//                 prompt: "Meet me at the dance floor",
//                 status: MessageStatus.pending,
//                 // Change to .pending or .cancelled
//                 seenText: "Delivered",
//                 onPressed: () {},
//                 isMessage: false,
//               ),
//               SizedBox(
//                 height: 10,
//               ),
//               MessageCard(
//                 name: "Emily Red",
//                 age: 23,
//                 prompt: "Can i buy you the drink!",
//                 status: MessageStatus.cancelled,
//                 // Change to .pending or .cancelled
//                 seenText: "Delivered",
//                 onPressed: () {},
//                 isMessage: false,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//   @override
//   getNavigator() {
//     return this;
//   }
//
//   @override
//   PageIdentifier getPageIdentifier() => PageIdentifier.message;
//
//   @override
//   void loadPageData({value}) {}
//
//   @override
//   Future<bool> provideOnWillPopScopeCallBack() {
//     throw UnimplementedError();
//   }
// }
import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/app_input_field.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/message/filter.dart';
import 'package:base_flutter/ui/message/message_card.dart';
import 'package:base_flutter/ui/message/navigator/message_navigator.dart';
import 'package:base_flutter/ui/message/vm/message_view_model.dart';
import 'package:base_flutter/ui/people%20at%20venue/people_at_venue.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Message extends StatefulWidget {
  const Message({super.key});

  @override
  State<Message> createState() => _MessageState();
}

class _MessageState extends BaseState<Message,MessageViewModel> implements MessageNavigator {
  int selectedTab = 0; // 0 for SEND, 1 for RECEIVED
  int customMessageCount=2;

  Color _getCardBackground(int tabIndex) {
    return tabIndex == 0
        ? AppColors.whiteE9
        : AppColors.primaryColor.withOpacity(0.1);
  }

  final messageController = TextEditingController();

  // Custom Segmented Filter Widget
  Widget buildSegmentedFilter() {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedTab = 0;
                });
              },
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: selectedTab == 0 ? AppColors.primaryColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Center(
                  child: Text(
                    "SEND",
                    style: AppTextStyles.text7_14.copyWith(
                      color: selectedTab == 0 ? Colors.white : Colors.grey[600],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedTab = 1;
                });
              },
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: selectedTab == 1 ? AppColors.primaryColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Center(
                  child: Text(
                    "RECEIVED",
                    style: AppTextStyles.text7_14.copyWith(
                      color: selectedTab == 1 ? Colors.white : Colors.grey[600],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showChatBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) {
        final mediaQuery = MediaQuery.of(context);
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            height: mediaQuery.size.height * 0.6,
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    height: 5,
                    width: 66,
                    decoration: BoxDecoration(
                      color: AppColors.grayD9,
                    ),
                  ),
                ),

                SizedBox(
                  height: 20,
                ),
                // Title
                Text(
                  "SOPHIE's CONVERSATION",
                  style: AppTextStyles.text5_20,
                ),
                const SizedBox(height: 20),

                // First message (sent)
                Align(
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ClipOval(
                        child: Image.asset(
                          "assets/images/one.jpg",
                          height: 32,
                          width: 32,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(41),
                        ),
                        child: Text(
                          "Meet me at the bar!",
                          style: AppTextStyles.text5_16Satoshi,
                        ),
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      Text(
                        "14:30",
                        style: AppTextStyles.text4_12,
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Accepted status
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipOval(
                      child: Image.asset(
                        "assets/images/one.jpg",
                        height: 32,
                        width: 32,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          height: 36,
                          width: 106,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.greenColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset("assets/svgIcon/like.svg"),
                              SizedBox(width: 3,),
                              Text(
                                "ACCEPTED",
                                style: AppTextStyles.text7_12SatoshiBold,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 110,
                          width: 292,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            child: Text(
                              "I can't able to find you at the bar, where are you?\nI am right here sitting at the fourth seat from the entry of restaurant",
                              style: AppTextStyles.text5_16Satoshi,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          "Now",
                          style: AppTextStyles.text4_12,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 110,
                ),
                customMessageCount>1?Text("You have consume your one message, you can not send more messages.",style: AppTextStyles.text5_14.copyWith(color: AppColors.gray83
                ),textAlign: TextAlign.center,): AppInputField(
                  label: "",
                  hint: "Send Message",
                  controller: messageController,
                  suffix: SvgPicture.asset("assets/svgIcon/send.svg"),
                  suffixText: "Send",
                )
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  @override
  Widget buildBody() {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg")
          ),
        ),
        title: Text(
          "ALL MESSAGES",
          style: AppTextStyles.text5_20,
        ),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.more_horiz))],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20,),
              buildSegmentedFilter(),
              SizedBox(
                height: 15,
              ),
              Text(
                "3 Interactions",
                style: AppTextStyles.text7_14.copyWith(color: AppColors.black),
              ),
              SizedBox(
                height: 10,
              ),
              // Sophie's message card - changes based on tab
              MessageCard(
                name: "Sophie",
                age: 24,
                prompt: "Meet me at the bar!",
                status: selectedTab == 0 ? MessageStatus.accepted : MessageStatus.pending,
                seenText: "Seen",
                isMessage: selectedTab == 0 ? true : false,
                showActionButtons: selectedTab == 1, // Show ACCEPT/CANCEL buttons on RECEIVED tab
                onPressed: () {
                  if (selectedTab == 0) {
                    showChatBottomSheet(context);
                  }
                },
                onAccept: () {
                  // Handle accept action
                  print("Accepted Sophie's message");
                },
                onCancel: () {
                  // Handle cancel action
                  print("Cancelled Sophie's message");
                },
              ),
              SizedBox(
                height: 10,
              ),
              // Marie's message card - changes based on tab
              MessageCard(
                name: "Marie Thomas",
                age: 26,
                prompt: "Meet me at dance floor!",
                status: selectedTab == 0 ? MessageStatus.pending : MessageStatus.accepted,
                seenText: "Delivered",
                onPressed: () {},
                isMessage: false,
                showActionButtons: false,
              ),
              SizedBox(
                height: 10,
              ),
              // Emily's message card - same on both tabs
              MessageCard(
                name: "Emily Red",
                age: 23,
                prompt: "Can i buy you the drink!",
                status: MessageStatus.cancelled,
                seenText: selectedTab == 1 ? "Seen" : "Delivered",
                onPressed: () {},
                isMessage: false,
                showActionButtons: false,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  getNavigator() {
    return this;
  }

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.message;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    throw UnimplementedError();
  }
}