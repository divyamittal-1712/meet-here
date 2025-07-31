import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/people%20at%20venue/chat_icon.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PeopleAtVenue extends StatefulWidget {
  const PeopleAtVenue({super.key});

  @override
  State<PeopleAtVenue> createState() => _PeopleAtVenueState();
}

class _PeopleAtVenueState extends State<PeopleAtVenue> {
  bool isFreeValid = false;


  // Initialize as empty or a default value




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Container(
            height: 32,
            width: 32,
            decoration: BoxDecoration(
              color: AppColors.whiteF2,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_back_ios,
                    size: 16,
                  )),
            ),
          ),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.location_on),
            TextView(
              text: " The Urban Loft",
              size: 14,
              weight: FontWeight.w500,
              typeFace: TypeFace.semiBold,
            ),
          ],
        ),
        actions: [
          ChatNotificationIcon(
            height: 32,
            width: 32,
            color: AppColors.whiteF2,
            bubbleHeight: 10,
            bubbleWidth: 10,
            onTap: () {
              // showFilterBottomSheet(context);
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              height: 32,
              width: 32,
              decoration: BoxDecoration(
                color: AppColors.whiteF2,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: IconButton(
                  icon: Icon(
                    FontAwesomeIcons.filter,
                    size: 16,
                  ),
                  onPressed: () {},
                ),
              ),
            ),
          )
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Image.asset("assets/images/door.png")),
          SizedBox(
            height: 15,
          ),
          TextView(
            text: isFreeValid ? "No More People!" : "Free Profile Visits Over!",
            size: 32,
          ),
          TextView(
            text: isFreeValid
                ? "Wait for more people to come at venue, till\nthen buy a beer and enjoy!"
                : "You can wait for 30 minutes to refresh or subscribe\nto get all profile visits.",
            size: 14,
            weight: FontWeight.w400,
            textAlign: TextAlign.center,
            color: AppColors.black33,
          ),
          SizedBox(
            height: 30,
          ),
          AppButton(
              text: isFreeValid
                  ? "CHECK MORE VENUES NEARBY"
                  : "CHECK SUBSCRIPTION PLANS",
              height: 56,
              width: 282,
              onPressed: () {
                // Add your verification logic here
              }),
        ],
      ),
    );
  }
}


