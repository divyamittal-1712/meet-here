import 'dart:typed_data';

import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/data/network/status.dart';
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
import 'package:provider/provider.dart';

class Message extends StatefulWidget {
  final int? venueId;
  const Message({super.key, required this.venueId});

  @override
  State<Message> createState() => _MessageState();
}

class _MessageState extends BaseState<Message,MessageViewModel> implements MessageNavigator {
  int selectedTab = 0; // 0 for SEND, 1 for RECEIVED
  int customMessageCount=0;
  // Color _getCardBackground(int tabIndex) {
  //   return tabIndex == 0
  //       ? AppColors.whiteE9
  //       : AppColors.primaryColor.withOpacity(0.1);
  // }

  final messageController = TextEditingController();
  @override
  void initState(){
    print("Message screen venue id is: ${widget.venueId}");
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
      'venue_id': widget.venueId,
      'type': type
    });
    Future.delayed(Duration(seconds: 3), () {
      print("🔧 After 3 seconds - isLoading: ${viewModel.isLoading}, requestData.length: ${viewModel.requestData.length}");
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
                padding: const EdgeInsets.all(6.0),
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

  void showChatBottomSheet(BuildContext context,int userId) {

    showModalBottomSheet(
      context: context,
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
            child: viewModel.chatHistory.isEmpty?Column(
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
                const SizedBox(height: 20),
                Text(
                  "CONVERSATION",
                  style: AppTextStyles.text5_20,
                ),
                const Expanded(
                  child: Center(child: Text("No messages yet")),
                ),
              ],
            ):
            Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: viewModel.chatHistory.length,
                    itemBuilder: (context,index) {
                      final chat = viewModel.chatHistory[index];
                      final userName = viewModel.requestData.isNotEmpty
                          ? (viewModel.requestData.firstWhere(
                            (element) => element.userId == userId,
                        orElse: () => viewModel.requestData.first,
                      ).userName ?? "User")
                          : "User";
                      final message = chat.message ?? "";
                      final isSender = chat.senderUserId == userId;
                      print("Username is: $userName");
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (index == 0) ...[
                            Center(
                              child: Container(
                                height: 5,
                                width: 66,
                                decoration: BoxDecoration(
                                  color: AppColors.grayD9,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              "$userName's CONVERSATION",
                              style: AppTextStyles.text5_20,
                            ),
                            const SizedBox(height: 20),
                          ],
                          if (isSender) ...[
                            // Sender message (right aligned)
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
                                  const SizedBox(width: 5),
                                  Flexible(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4, horizontal: 12),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[200],
                                        borderRadius: BorderRadius.circular(41),
                                      ),
                                      child: Text(
                                        message,
                                        style: AppTextStyles.text5_16Satoshi,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    chat.createdAt?.split(" ").last.substring(0, 5) ?? "Now",
                                    style: AppTextStyles.text4_12,
                                  )
                                ],
                              ),
                            ),
                          ] else ...[
                            // Receiver message (left aligned)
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
                                Flexible(
                                  child: Column(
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
                                            const SizedBox(width: 3),
                                            Text(
                                              "ACCEPTED",
                                              style: AppTextStyles.text7_12SatoshiBold,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Container(
                                        constraints: BoxConstraints(
                                          maxWidth: mediaQuery.size.width * 0.7,
                                          minHeight: 50,
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 10),
                                        decoration: BoxDecoration(
                                          color: Colors.grey[200],
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: Text(
                                          message,
                                          style: AppTextStyles.text5_16Satoshi,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        chat.createdAt?.split(" ").last.substring(0, 5) ?? "Now",
                                        style: AppTextStyles.text4_12,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                          SizedBox(
                            height: 20,
                          ),
                        ],
                      );
                    }
                  ),
                ),
                customMessageCount>1?Text("You have consume your one message, you can not send more messages.",style: AppTextStyles.text5_14.copyWith(color: AppColors.gray83
                ),textAlign: TextAlign.center,): AppInputField(
                  label: "",
                  hint: "Send Message",
                  controller: viewModel.messageController,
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
              // Builder(
              //     builder: (context) {
              //       print("🔍 Builder called - isLoading: ${viewModel.isLoading}, requestData.length: ${viewModel.requestData.length}");
              //
              //       if (viewModel.isLoading) {
              //         return Center(child: CircularProgressIndicator());
              //       }
              //
              //       if (viewModel.requestData.isEmpty) {
              //         return Center(
              //           child: Padding(
              //             padding: const EdgeInsets.all(20.0),
              //             child: Text(
              //               selectedTab == 0 ? "No sent messages found" : "No received messages found",
              //               style: AppTextStyles.text5_16Satoshi,
              //             ),
              //           ),
              //         );
              //       }
              //
              //       return ListView.builder(
              //         shrinkWrap: true,
              //         physics: NeverScrollableScrollPhysics(),
              //         itemCount: viewModel.requestData.length,
              //         itemBuilder: (context, index) {
              //           final request = viewModel.requestData[index];
              //           print("🔧 Building card for: ${request.userName}");
              //
              //           return Padding(
              //             padding: const EdgeInsets.only(bottom: 10),
              //             child: MessageCard(
              //               name: request.userName ?? "Unknown User",
              //               age: request.age ?? 0,
              //               prompt:  request.interactionPrompt?? "",
              //               status: _getMessageStatus(request.status),
              //               seenText: request.isRead == 1 ? "Seen" : "Delivered",
              //               isMessage: request.status == 1,
              //               showActionButtons: selectedTab == 1 && request.status == 0,
              //               onPressed: () {
              //                 if (request.status == 1) {
              //                   showChatBottomSheet(context);
              //                 }
              //               },
              //               onAccept: () {
              //                 print("Accepted ${request.userName}'s message");
              //                 viewModel.acceptRequest(request.id!, widget.venueId);
              //               },
              //               onCancel: () {
              //                 print("Cancelled ${request.userName}'s message");
              //                 viewModel.rejectRequest(request.id!, widget.venueId);
              //               },
              //             ),
              //           );
              //         },
              //       );
              //     }
              // ),
              AnimatedBuilder(animation: viewModel, builder: (context,child){
                print("🔍 AnimatedBuilder called - isLoading: ${viewModel.isLoading}, requestData.length: ${viewModel.requestData.length}");
                if(viewModel.isLoading){
                  return Center(child: CircularProgressIndicator(),);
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
                        prompt: request.interactionPrompt ?? "",
                        status: _getMessageStatus(request.status),
                        seenText: request.isRead == 1 ? "Seen" : "Delivered",
                        isMessage: request.status == 1,
                        showActionButtons: selectedTab == 1 && request.status == 0,
                        onPressed: () {
                          if (request.status == 1 && request.userId != null) {
                            viewModel.callGetUserChats(
                              queryData: {
                                "venue_id": widget.venueId,
                                "to_user_id": request.userId,
                              },
                            );
                            showChatBottomSheet(context, request.userId!);
                          }
                        },

                        onAccept: () {
                          print("Accepted ${request.userName}'s message");
                          viewModel.acceptRequest(request.id!, widget.venueId);
                        },
                        onCancel: () {
                          print("Cancelled ${request.userName}'s message");
                          viewModel.rejectRequest(request.id!, widget.venueId);
                        },
                      ),
                    );
                  },
                );
              },)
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