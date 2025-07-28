import 'package:base_flutter/constants/colors.dart';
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

  Color _getCardBackground(int tabIndex) {
    return tabIndex == 0
        ? AppColors.whiteE9
        : AppColors.primaryColor.withOpacity(0.1);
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
      body: Padding(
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
            ),
          ],
        ),
      ),
    );
  }
}
