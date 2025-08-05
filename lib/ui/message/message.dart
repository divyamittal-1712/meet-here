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
import 'package:base_flutter/helpers/snack_bar_helper.dart';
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
  final int venueId = 34;
  // Color _getCardBackground(int tabIndex) {
  //   return tabIndex == 0
  //       ? AppColors.whiteE9
  //       : AppColors.primaryColor.withOpacity(0.1);
  // }

  final messageController = TextEditingController();
  @override
  void initState(){
    WidgetsBinding.instance.addPostFrameCallback((_){
      if (mounted) {
        _loadMessages();
      }
    });
    super.initState();
  }
  void _loadMessages() {
    if (!mounted) return;

    int type = selectedTab == 0 ? 1 : 2; // 1 for sent, 2 for received
    viewModel.callGetConnectionRequests(queryData: {
      'venue_id': venueId,
      'type': type
    });
  }

  // Custom Segmented Filter Widget
  Widget buildSegmentedFilter() {
    return Container(
      height: 48,
      width: 370,
      decoration: BoxDecoration(
        color: AppColors.whiteE9,
        borderRadius: BorderRadius.circular(38),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedTab = 0;
                });
                _loadMessages();
              },
              child: Padding(
                padding: const EdgeInsets.all(6.0),
                child: Container(
                  height: 36,
                  width: 171,
                  decoration: BoxDecoration(
                    color: selectedTab == 0 ? AppColors.primaryColor : Colors.transparent,
                    borderRadius: BorderRadius.circular(38),
                  ),
                  child: Center(
                    child: Text(
                      "SEND",
                      style: AppTextStyles.text7_14.copyWith(
                        color: selectedTab == 0 ? Colors.white : AppColors.gray80,
                      ),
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
                _loadMessages();
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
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
                        color: selectedTab == 1 ? Colors.white : AppColors.gray80,
                        fontWeight: FontWeight.w600,
                      ),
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
  MessageStatus _getMessageStatus(int? status) {
    switch (status) {
      case 0:
        return MessageStatus.pending;
      case 1:
        return MessageStatus.accepted;
      case 2:
        return MessageStatus.cancelled;
      default:
        return MessageStatus.pending;
    }
  }

  // MessageStatus _getMessageStatus(int? status) {
  //   switch (status) {
  //     case 0:
  //       return MessageStatus.pending;
  //     case 1:
  //       return MessageStatus.accepted;
  //     case 2:
  //       return MessageStatus.cancelled;
  //     default:
  //       return MessageStatus.pending;
  //   }
  // }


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
                "${viewModel.requestResponse.data?.totalInteractions??0} Interactions",
                style: AppTextStyles.text7_14.copyWith(color: AppColors.black),
              ),
              // Container(
              //   padding: EdgeInsets.all(8),
              //   color: Colors.red.withOpacity(0.1),
              //   child: Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Text("🐛 DEBUG INFO:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
              //       Text("isLoading: ${viewModel.isLoading}", style: TextStyle(color: Colors.red)),
              //       Text("requestData length: ${viewModel.requestData.length}", style: TextStyle(color: Colors.red)),
              //       Text("requestData isEmpty: ${viewModel.requestData.isEmpty}", style: TextStyle(color: Colors.red)),
              //       Text("API Response Status: ${viewModel.requestResponse.status}", style: TextStyle(color: Colors.red)),
              //       Text("Response Data: ${viewModel.requestResponse.data?.toJson()}", style: TextStyle(color: Colors.red, fontSize: 10)),
              //     ],
              //   ),
              // ),
              SizedBox(
                height: 10,
              ),
              Builder(
                  builder: (context) {
                    print("🔍 Builder called - isLoading: ${viewModel.isLoading}, requestData.length: ${viewModel.requestData.length}");

                    if (viewModel.isLoading) {
                      return Center(child: CircularProgressIndicator());
                    }

                    if (viewModel.requestData.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Text(
                            selectedTab == 0 ? "No sent messages found" : "No received messages found",
                            style: AppTextStyles.text5_16Satoshi,
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: viewModel.requestData.length,
                      itemBuilder: (context, index) {
                        final request = viewModel.requestData[index];
                        print("🔧 Building card for: ${request.userName}");

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: MessageCard(
                            name: request.userName ?? "Unknown User",
                            age: request.age ?? 0,
                            prompt:  request.interactionPrompt?? "",
                            status: _getMessageStatus(request.status),
                            seenText: request.isRead == 1 ? "Seen" : "Delivered",
                            isMessage: request.status == 1,
                            showActionButtons: selectedTab == 1 && request.status == 0,
                            onPressed: () {
                              if (request.status == 1) {
                                showChatBottomSheet(context);
                              }
                            },
                            onAccept: () {
                              print("Accepted ${request.userName}'s message");
                              viewModel.acceptRequest(request.id!, venueId);
                            },
                            onCancel: () {
                              print("Cancelled ${request.userName}'s message");
                              viewModel.rejectRequest(request.id!, venueId);
                            },
                          ),
                        );
                      },
                    );
                  }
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
  @override
  void onError(String message) {
    // ScaffoldMessenger.of(context).showSnackBar(
    //   SnackBar(
    //     content: Text(message),
    //     backgroundColor: Colors.red,
    //     duration: Duration(seconds: 3),
    //   ),
    // );
    if(mounted){
      try{
        SnackBarHelper.showNewErrorMessageDialog(context, message);
      }catch(e){
        print("Error showing error dialog: $e");
        if(mounted){
          SnackBarHelper.showNewErrorMessageDialog(context, message);
        }
      }
    }
  }

  @override
  void showSuccess(String message) {
    if (mounted) {
      try {
        SnackBarHelper.showNewSuccessMessageDialog(context, message);
      } catch (e) {
        print("Error showing success dialog: $e");
        // Fallback to basic snackbar if helper fails
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
            ),
          );
        }
      }
    }
  }
}