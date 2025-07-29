import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/notification/notification_tile.dart';
import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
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
          text: "NOTIFICATIONS",
          size: 20,
          weight: FontWeight.w500,
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.more_horiz)),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 10,
              ),
              TextView(
                text: "Today",
                weight: FontWeight.w700,
                size: 14,
              ),
              SizedBox(
                height: 10,
              ),
              NotificationTile(
                color: AppColors.blueColor,
                icon: Icons.payment,
                iconColor: AppColors.primaryColor,
                title: "Payment Successful",
                subtitle:
                    "Your payment of \$29.99 has been\nprocessed successfully.",
                time: "2 min ago",
              ),
              SizedBox(
                height: 10,
              ),
              NotificationTile(
                color: AppColors.pinkColor,
                title: "Message Received",
                subtitle: "Sara send you a message",
                time: "6 hrs ago",
                isNew: true,
              ),SizedBox(
                height: 10,
              ),
              NotificationTile(
                color: AppColors.yellowBD,
                title: "Request Accepted",
                subtitle: "Emma Rose accepted your request (Join me at dance floor)",
                time: "2 days ago",
              ),
              SizedBox(
                height: 10,
              ),
              NotificationTile(
                color: AppColors.grayFA,
                title: "Message Received",
                subtitle: "Sara send you a message",
                time: "1 week ago",
                is1Week: true,
              ),
              SizedBox(height:20),
              TextView(text: "Yesterday",size: 14,color: AppColors.gray80,weight: FontWeight.w700,),
              SizedBox(height:20),
              NotificationTile(
                color: AppColors.grayFA,
                title: "Request Accepted",
                subtitle: "Emma Rose accepted your request (Join me at dance floor)",
                time: "12:43",
                is1Week: true,
              ),
              SizedBox(height:10),
              NotificationTile(
                color: AppColors.grayFA,
                title: "Message Received",
                subtitle: "Sara send you a message",
                time: "21:45",
                is1Week: true,
              ),SizedBox(height:20),
              TextView(text: "Yesterday",size: 14,color: AppColors.gray80,weight: FontWeight.w700,),
              SizedBox(height:20),
              NotificationTile(
                color: AppColors.grayFA,
                title: "Request Accepted",
                subtitle: "Emma Rose accepted your request (Join me at dance floor)",
                time: "12:43",
                is1Week: true,
              ),
              SizedBox(height:10),
              NotificationTile(
                color: AppColors.grayFA,
                title: "Message Received",
                subtitle: "Sara send you a message",
                time: "21:45",
                is1Week: true,
              ),
              SizedBox(height: 20,)
            ],
          ),
        ),
      ),
    );
  }
}
