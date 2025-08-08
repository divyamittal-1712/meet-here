import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/data/models/interaction_prompt/interaction_prompt_response.dart';
import 'package:base_flutter/data/network/status.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/helpers/snack_bar_helper.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/app_droup_down_field.dart';
import 'package:base_flutter/ui/common/app_input_field.dart';
import 'package:base_flutter/ui/message/message_card.dart';
import 'package:base_flutter/ui/message/navigator/message_navigator.dart';
import 'package:base_flutter/ui/message/vm/message_view_model.dart';
import 'package:base_flutter/ui/prompt%20screen/vm/prompt_screen_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class Message extends StatefulWidget {
  final int? venueId;

  const Message({super.key, required this.venueId});

  @override
  State<Message> createState() => _MessageState();
}

class _MessageState extends BaseState<Message, MessageViewModel>
    implements MessageNavigator {
  int selectedTab = 0; // 0 for SEND, 1 for RECEIVED
  int customMessageCount = 0;
  PromptScreenViewModel promptModel=PromptScreenViewModel();



  final messageController = TextEditingController();

  @override
  void initState() {

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _loadMessages();
      }
    });
    super.initState();
  }

  void _loadMessages() {
    if (!mounted) return;

    int type = selectedTab == 0 ? 1 : 2; // 1 for sent, 2 for received
    viewModel.callGetConnectionRequests(
        queryData: {'venue_id': widget.venueId, 'type': type});
    Future.delayed(Duration(seconds: 3), () {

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
                    color: selectedTab == 0
                        ? AppColors.primaryColor
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(38),
                  ),
                  child: Center(
                    child: Text(
                      "SEND",
                      style: AppTextStyles.text7_14.copyWith(
                        color:
                            selectedTab == 0 ? Colors.white : AppColors.gray80,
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
                    color: selectedTab == 1
                        ? AppColors.primaryColor
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Center(
                    child: Text(
                      "RECEIVED",
                      style: AppTextStyles.text7_14.copyWith(
                        color:
                            selectedTab == 1 ? Colors.white : AppColors.gray80,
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

  void showChatBottomSheet(BuildContext context, int userId, {int? venueId}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) {
        final mediaQuery = MediaQuery.of(context);
        bool shouldShowDropdown = viewModel.isCustomMessage == true;

        return StatefulBuilder(
          builder: (context, setState) {
            // ✅ Load prompts if needed
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (shouldShowDropdown && promptModel.interactionPromptData.isEmpty) {
                promptModel.callGetInteractionPrompt();
              }
            });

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
                  children: [
                    // ✅ Top handle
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

                    // ✅ Header with user name
                    AnimatedBuilder(
                      animation: viewModel,
                      builder: (context, child) {
                        final userName = viewModel.requestData.isNotEmpty
                            ? (viewModel.requestData
                            .firstWhere(
                              (element) => element.userId == userId,
                          orElse: () => viewModel.requestData.first,
                        )
                            .userName ?? "User")
                            : "User";

                        return Text(
                          viewModel.chatHistory.isEmpty
                              ? "CONVERSATION"
                              : "$userName's CONVERSATION",
                          style: AppTextStyles.text5_20,
                        );
                      },
                    ),
                    const SizedBox(height: 20),

                    // ✅ Chat content with loading state
                    Expanded(
                      child: AnimatedBuilder(
                        animation: viewModel,
                        builder: (context, child) {
                          // ✅ Show loader while fetching chat data
                          if (viewModel.chatResponse.status == Status.LOADING) {
                            return const Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircularProgressIndicator(),
                                  SizedBox(height: 16),
                                  Text(
                                    "Loading conversation...",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }

                          // ✅ Show error state if needed
                          if (viewModel.chatResponse.status == Status.ERROR) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.error_outline,
                                    size: 48,
                                    color: Colors.red,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    "Failed to load conversation",
                                    style: AppTextStyles.text5_16,
                                  ),
                                  const SizedBox(height: 8),
                                  ElevatedButton(
                                    onPressed: () {
                                      viewModel.callGetUserChats(
                                        queryData: {
                                          "venue_id": venueId,
                                          "to_user_id": userId,
                                        },
                                      );
                                    },
                                    child: const Text("Retry"),
                                  ),
                                ],
                              ),
                            );
                          }

                          // ✅ Show empty state or chat messages
                          if (viewModel.chatHistory.isEmpty) {
                            return const Center(
                              child: Text(
                                "No messages yet",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                            );
                          }

                          // ✅ Show chat messages
                          return ListView.builder(
                            itemCount: viewModel.chatHistory.length,
                            itemBuilder: (context, index) {
                              final chat = viewModel.chatHistory[index];
                              final userName = viewModel.requestData.isNotEmpty
                                  ? (viewModel.requestData
                                  .firstWhere(
                                    (element) => element.userId == userId,
                                orElse: () => viewModel.requestData.first,
                              )
                                  .userName ?? "User")
                                  : "User";
                              final message = chat.message ?? "";
                              final isSender = chat.senderUserId == userId;

                              int? messageStatus;
                              if (viewModel.requestData.isNotEmpty) {
                                try {
                                  final correspondingRequest = viewModel.requestData.firstWhere(
                                        (element) => element.userId == userId,
                                    orElse: () => viewModel.requestData.first,
                                  );
                                  messageStatus = correspondingRequest.status;
                                } catch (e) {
                                  messageStatus = 1;
                                }
                              }

                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (isSender) ...[
                                    // Sender message (right aligned)
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          ClipOval(
                                            child: Image.network(
                                              viewModel.requestData[index].userProfileImage ?? "",
                                              height: 32,
                                              width: 32,
                                              fit: BoxFit.cover,
                                              errorBuilder: (context, error, stackTrace) {
                                                return Image.asset(
                                                  "assets/images/one.jpg",
                                                  height: 48,
                                                  width: 48,
                                                  fit: BoxFit.cover,
                                                );
                                              },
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
                                            chat.createdAt
                                                ?.split(" ")
                                                .last
                                                .substring(0, 5) ??
                                                "Now",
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
                                          child: Image.network(
                                            chat.senderProfileImage ?? "",
                                            height: 48,
                                            width: 48,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Image.asset(
                                                "assets/images/one.jpg",
                                                height: 48,
                                                width: 48,
                                                fit: BoxFit.cover,
                                              );
                                            },
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Flexible(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              _buildStatusContainerFitted(messageStatus),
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
                                                chat.createdAt
                                                    ?.split(" ")
                                                    .last
                                                    .substring(0, 5) ??
                                                    "Now",
                                                style: AppTextStyles.text4_12,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                  const SizedBox(height: 20),
                                ],
                              );
                            },
                          );
                        },
                      ),
                    ),

                    // ✅ Message sending loader
                    AnimatedBuilder(
                      animation: viewModel,
                      builder: (context, child) {
                        if (viewModel.userSendResponse.status == Status.LOADING) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColors.primaryColor ?? Colors.blue,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "Sending...",
                                  style: AppTextStyles.text4_12.copyWith(
                                    color: AppColors.gray83,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),

                    // ✅ Input field (only show when not loading chat data)
                    AnimatedBuilder(
                      animation: viewModel,
                      builder: (context, child) {
                        // Don't show input while loading chat data
                        if (viewModel.chatResponse.status == Status.LOADING) {
                          return const SizedBox.shrink();
                        }

                        bool currentShouldShowDropdown = viewModel.isCustomMessage == true;

                        if (currentShouldShowDropdown) {
                          return _buildInteractionPromptDropdownSafe(context, userId, venueId, setState);
                        } else {
                          return _buildTextInputField(context, userId, venueId, setState);
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildInteractionPromptDropdownSafe(BuildContext context, int userId, int? venueId, StateSetter setState) {
    return AnimatedBuilder(
      animation: promptModel,
      builder: (context, child) {
        if (promptModel.interactionPromptResponse.status == Status.LOADING) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.primaryColor ?? Colors.blue,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  "Loading message options...",
                  style: AppTextStyles.text4_12.copyWith(color: AppColors.gray83),
                ),
              ],
            ),
          );
        }

        if (promptModel.interactionPromptResponse.status == Status.ERROR) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              children: [
                Text(
                  "Failed to load message options",
                  style: AppTextStyles.text4_12.copyWith(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () {
                    if (mounted) {
                      promptModel.retryLoadPrompts();
                    }
                  },
                  child: Text(
                    "Retry",
                    style: AppTextStyles.text5_14.copyWith(color: AppColors.primaryColor),
                  ),
                ),
              ],
            ),
          );
        }

        if (promptModel.hasPrompts) {
          List<String> promptMessages = promptModel.interactionPromptData
              .map((prompt) => prompt.messageText ?? "No message")
              .toList();

          Map<String, InteractionPrompts> messageToPromptMap = {};
          for (var prompt in promptModel.interactionPromptData) {
            messageToPromptMap[prompt.messageText ?? "No message"] = prompt;
          }

          return AppDropdownField(
            label: "",
            hint: "Tap to select and send a message",
            items: promptMessages,
            value: null,
            iconPath: "assets/svgIcon/send.svg",
            onChanged: (String? selectedMessage) async {
              if (selectedMessage != null && mounted) {
                InteractionPrompts? selectedPrompt = messageToPromptMap[selectedMessage];

                if (selectedPrompt != null) {


                  // ✅ Try the main approach first
                  await _sendInteractionPromptMessage(
                    context,
                    selectedPrompt,
                    userId,
                    venueId,
                    setState,
                  );

                  // ✅ If that fails, you can try the alternative approach
                  // await _sendInteractionPromptMessageAlternative(
                  //   context,
                  //   selectedPrompt,
                  //   userId,
                  //   venueId,
                  //   setState,
                  // );
                }
              }
            },
          );
        }

        return _buildTextInputField(context, userId, venueId, setState);
      },
    );
  }

// ✅ Build text input field for custom messages
  Widget _buildTextInputField(BuildContext context, int userId, int? venueId, StateSetter setState) {
    return AppInputField(
      label: "",
      hint: "Send Message",
      controller: viewModel.messageController,
      suffix: GestureDetector(
        onTap: () async {
          await _sendCustomMessage(context, userId, venueId, setState);
        },
        child: Row(
          children: [
            SvgPicture.asset("assets/svgIcon/send.svg"),
            const SizedBox(width: 4),
            Text(
              "SEND",
              style: AppTextStyles.text5_16.copyWith(color: AppColors.primaryColor),
            ),
          ],
        ),
      ),
    );
  }

// ✅ Function to send predefined message
  Future<void> _sendInteractionPromptMessage(
      BuildContext context,
      InteractionPrompts selectedPrompt,
      int userId,
      int? venueId,
      StateSetter setState,
      ) async {
    // ✅ Check if context is still mounted
    if (!mounted) {
      print("❌ Widget not mounted, aborting send");
      return;
    }

    try {

      // Set required parameters
      viewModel.userId = userId;
      viewModel.venueId = venueId ?? 34;

      // Set the message text in controller
      viewModel.messageController.text = selectedPrompt.messageText ?? "";

      // ✅ CRITICAL FIX: Try sending interaction prompts as custom messages
      // Based on the API error, it seems interaction prompts should be sent without prompt ID
      viewModel.isCustomMessage = true; // Changed to true

      // ✅ Send message WITHOUT interaction prompt ID (treat as custom message)
      await viewModel.sendMessageRequest();
      // Removed: interactionPromptId: selectedPrompt.id

      await Future.delayed(const Duration(milliseconds: 100));

      // ✅ Check if context is still valid before showing UI feedback
      if (!mounted) {

        return;
      }

      if (viewModel.userSendResponse.status == Status.COMPLETED) {


        // Clear message field
        viewModel.messageController.clear();

        // Refresh chat history
        await viewModel.callGetUserChats(
          queryData: {
            'to_user_id': userId,
            'venue_id': venueId ?? 34,
          },
        );

        // ✅ Safe setState check
        if (mounted) {
          setState(() {

          });

          // ✅ Safe SnackBar check
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Message sent successfully!"),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 2),
              ),
            );
          }
        }
      } else if (viewModel.userSendResponse.status == Status.ERROR) {
        print("❌ Failed to send interaction prompt message: ${viewModel.userSendResponse.message}");

        if (mounted && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Failed to send: ${viewModel.userSendResponse.message}"),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      print("💥 Error sending interaction prompt message: $e");

      // ✅ Safe error handling
      if (mounted && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Failed to send message: $e"),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }


// ✅ Function to send custom message
  Future<void> _sendCustomMessage(BuildContext context, int userId, int? venueId, StateSetter setState) async {
    if (!mounted) {

      return;
    }

    if (viewModel.messageController.text.trim().isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please enter a message"),
            backgroundColor: Colors.orange,
          ),
        );
      }
      return;
    }

    if (viewModel.userSendResponse.status == Status.LOADING) {
      return;
    }

    try {


      viewModel.userId = userId;
      viewModel.venueId = venueId ?? 34;
      viewModel.isCustomMessage = true;



      await viewModel.sendMessageRequest();

      await Future.delayed(const Duration(milliseconds: 100));

      if (!mounted) {

        return;
      }

      if (viewModel.userSendResponse.status == Status.COMPLETED) {


        viewModel.messageController.clear();

        await viewModel.callGetUserChats(
          queryData: {
            'to_user_id': userId,
            'venue_id': venueId ?? 34,
          },
        );

        if (mounted) {
          setState(() {

          });

          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Message sent successfully!"),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 2),
              ),
            );
          }
        }
      } else if (viewModel.userSendResponse.status == Status.ERROR) {
        print("❌ Failed to send custom message: ${viewModel.userSendResponse.message}");

        if (mounted && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Failed to send: ${viewModel.userSendResponse.message}"),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      print("💥 Error sending custom message: $e");

      if (mounted && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Failed to send message: $e"),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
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
  String _getStatusText(MessageStatus status) {
    switch (status) {
      case MessageStatus.accepted:
        return "ACCEPTED";
      case MessageStatus.pending:
        return "PENDING";
      case MessageStatus.cancelled:
        return "CANCELLED";
    }
  }
  Color _getStatusColor(MessageStatus status) {
    switch (status) {
      case MessageStatus.pending:
        return Colors.orange;
      case MessageStatus.accepted:
        return AppColors.greenColor ;
      case MessageStatus.cancelled:
        return AppColors.redCancelColor ;
    }
  }

// ✅ 5. Helper function to get status icon
  String _getStatusIcon(MessageStatus status) {
    switch (status) {
      case MessageStatus.pending:
        return "assets/svgIcon/clock.svg"; // or appropriate pending icon
      case MessageStatus.accepted:
        return "assets/svgIcon/like.svg";
      case MessageStatus.cancelled:
        return "assets/svgIcon/close.svg"; // or appropriate cancelled icon
    }
  }
  Widget _buildStatusContainerFitted(int? messageStatus) {
    final status = _getMessageStatus(messageStatus);
    final statusText = _getStatusText(status);
    final statusColor = _getStatusColor(status);
    final statusIcon = _getStatusIcon(status);
    return Container(
      height: 36,
      constraints: const BoxConstraints(
        minWidth: 80,  // Minimum width
        maxWidth: 150, // Maximum width (optional)
      ),
      padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 4),
      decoration: BoxDecoration(
        color: statusColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown, // Scales down if content is too large
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(statusIcon),
            const SizedBox(width: 3),
            Text(
              statusText,
              style: AppTextStyles.text7_12SatoshiBold.copyWith(
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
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
              child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg")),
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
              SizedBox(
                height: 20,
              ),
              buildSegmentedFilter(),
              SizedBox(
                height: 15,
              ),

              Consumer<MessageViewModel>(
                builder: (context,viewModel,child) {
                  final totalInteraction=viewModel.requestResponse.data?.totalInteractions??0;
                  return Text(
                    "$totalInteraction Interactions",
                    style: AppTextStyles.text7_14.copyWith(color: AppColors.black),
                  );
                }
              ),
              SizedBox(
                height: 10,
              ),
              AnimatedBuilder(
                animation: viewModel,
                builder: (context, child) {
                  if (viewModel.isLoading) {
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  if (viewModel.requestData.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Text(
                          selectedTab == 0
                              ? "No sent messages found"
                              : "No received messages found",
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
                          profileImage: request.userProfileImage??"",
                          showActionButtons:
                              selectedTab == 1 && request.status == 0,
                          onPressed: () {
                            if (request.status == 1 && request.userId != null) {
                              viewModel.chatHistory.clear();
                              showChatBottomSheet(context, request.userId!,venueId: widget.venueId);
                              Future.delayed(Duration(milliseconds: 100),(){
                                viewModel.callGetUserChats(
                                  queryData: {
                                    "venue_id": widget.venueId,
                                    "to_user_id": request.userId,
                                  },
                                );
                              });

                            }
                          },
                          onAccept: () {
                            print("Accepted ${request.userName}'s message");
                            viewModel.acceptRequest(
                                request.id!, widget.venueId);
                          },
                          onCancel: () {
                            print("Cancelled ${request.userName}'s message");
                            viewModel.rejectRequest(
                                request.id!, widget.venueId);
                          },
                        ),
                      );
                    },
                  );
                },
              )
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
    if (mounted) {
      try {
        SnackBarHelper.showNewErrorMessageDialog(context, message);
      } catch (e) {
        print("Error showing error dialog: $e");
        if (mounted) {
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
