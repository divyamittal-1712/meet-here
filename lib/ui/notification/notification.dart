import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/notification/navigator/notification_navigator.dart';
import 'package:base_flutter/ui/notification/notification_tile.dart';
import 'package:base_flutter/ui/notification/vm/notification_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState
    extends BaseState<NotificationScreen, NotificationViewModel>
    implements NotificationNavigator {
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
          "NOTIFICATIONS",
          style: AppTextStyles.text5_20,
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
              Text(
                "Today",
                style: AppTextStyles.text7_14.copyWith(color: AppColors.black),
              ),
              SizedBox(
                height: 10,
              ),
              NotificationTile(
                color: AppColors.blueColor,
                svgAssetPath: 'assets/svgIcon/card.svg',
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
                image: Image.asset("assets/images/one.jpg"),
                color: AppColors.pinkColor,
                title: "Message Received",
                subtitle: "Sara send you a message",
                time: "6 hrs ago",
                isNew: true,
              ),
              SizedBox(
                height: 10,
              ),
              NotificationTile(
                image: Image.asset("assets/images/one.jpg"),
                color: AppColors.yellowBD,
                title: "Request Accepted",
                subtitle:
                    "Emma Rose accepted your request (Join me at dance floor)",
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
              SizedBox(height: 20),
              Text(
                "Yesterday",
                style: AppTextStyles.text7_14.copyWith(color: AppColors.gray80),
              ),
              SizedBox(height: 20),
              NotificationTile(
                color: AppColors.grayFA,
                title: "Request Accepted",
                subtitle:
                    "Emma Rose accepted your request (Join me at dance floor)",
                time: "12:43",
                is1Week: true,
              ),
              SizedBox(height: 10),
              NotificationTile(
                color: AppColors.grayFA,
                title: "Message Received",
                subtitle: "Sara send you a message",
                time: "21:45",
                is1Week: true,
              ),
              SizedBox(height: 20),
              Text(
                "9 June 2025",
                style: AppTextStyles.text7_14.copyWith(color: AppColors.gray80),
              ),
              SizedBox(height: 20),
              NotificationTile(
                color: AppColors.grayFA,
                title: "Request Accepted",
                subtitle:
                    "Emma Rose accepted your request (Join me at dance floor)",
                time: "12:43",
                is1Week: true,
              ),
              SizedBox(height: 10),
              NotificationTile(
                color: AppColors.grayFA,
                title: "Message Received",
                subtitle: "Sara send you a message",
                time: "21:45",
                is1Week: true,
              ),
              SizedBox(
                height: 20,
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
  PageIdentifier getPageIdentifier() => PageIdentifier.notification;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    throw UnimplementedError();
  }
}
