import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/app_input_field.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/message/filter.dart';
import 'package:base_flutter/ui/message/message_card.dart';
import 'package:base_flutter/ui/people%20at%20venue/people_at_venue.dart';
import 'package:flutter/material.dart';

class Message extends StatefulWidget {
  const Message({super.key});

  @override
  State<Message> createState() => _MessageState();
}

class _MessageState extends State<Message> {
  int selectedTab = 0;
  int customMessageCount=2;
  Color _getCardBackground(int tabIndex) {
    return tabIndex == 0
        ? AppColors.whiteE9
        : AppColors.primaryColor.withOpacity(0.1);
  }

  final messageController = TextEditingController();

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
                TextView(
                  text: "SOPHIE’s CONVERSATION",
                  size: 20,
                  weight: FontWeight.w500,
                  typeFace: TypeFace.medium,
                ),
                const SizedBox(height: 20),

                // First message (sent)
                Align(
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const CircleAvatar(
                        radius: 12,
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
                        child: TextView(
                          text: "Meet me at the bar!",
                          weight: FontWeight.w500,
                          size: 16,
                        ),
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      TextView(
                        text: "14:30",
                        color: AppColors.gray80,
                        weight: FontWeight.w400,
                        size: 12,
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Accepted status
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CircleAvatar(
                      radius: 12,
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.greenColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.thumb_up_outlined,
                                color: AppColors.white,
                                size: 14,
                              ),
                              TextView(
                                text: "ACCEPTED",
                                size: 12,
                                weight: FontWeight.w700,
                                typeFace: TypeFace.bold,
                                color: AppColors.white,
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
                            child: TextView(
                              text:
                                  "I can’t able to find you at the bar, where are you?\nI am right here sitting at the fourth seat from the entry of restaurant",
                              size: 16,
                              weight: FontWeight.w500,
                              typeFace: TypeFace.medium,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        TextView(
                          text: "Now",
                          size: 12,
                          weight: FontWeight.w400,
                          color: AppColors.gray80,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 120,
                ),
                customMessageCount>1?TextView(text: "You have consume your one message, you can not send more messages.",color: AppColors.gray80,size: 14,weight: FontWeight.w500,textAlign: TextAlign.center,): AppInputField(
                  label: "",
                  hint: "Send Message",
                  controller: messageController,
                  icon: Icon(
                    Icons.send,
                    color: AppColors.primaryColor,
                    size: 16,
                  ),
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
  Widget build(BuildContext context) {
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
            child: const CircleAvatar(
              backgroundColor: Color(0xFFF1F1F8),
              radius: 16,
              child: Icon(Icons.arrow_back_ios, size: 16, color: Colors.black),
            ),
          ),
        ),
        title: TextView(
          text: "ALL MESSAGES",
          size: 20,
          weight: FontWeight.w500,
          typeFace: TypeFace.medium,
        ),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.more_horiz))],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SegmentedFilter(),
              SizedBox(
                height: 10,
              ),
              TextView(
                text: "3 Interactions",
                size: 14,
                weight: FontWeight.w700,
                typeFace: TypeFace.bold,
              ),
              SizedBox(
                height: 10,
              ),
              MessageCard(
                name: "Sophie",
                age: 24,
                prompt: "Meet me at the bar!",
                status: MessageStatus.accepted,
                // Change to .pending or .cancelled
                seenText: "Seen",
                onPressed: () {
                  showChatBottomSheet(context);
                },
              ),
              SizedBox(
                height: 10,
              ),
              MessageCard(
                name: "Marie Thomas",
                age: 26,
                prompt: "Meet me at the dance floor",
                status: MessageStatus.pending,
                // Change to .pending or .cancelled
                seenText: "Delivered",
                onPressed: () {},
              ),
              SizedBox(
                height: 10,
              ),
              MessageCard(
                name: "Emily Red",
                age: 23,
                prompt: "Can i buy you the drink!",
                status: MessageStatus.cancelled,
                // Change to .pending or .cancelled
                seenText: "Delivered",
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
