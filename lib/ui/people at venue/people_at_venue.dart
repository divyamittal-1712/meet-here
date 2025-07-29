import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
class PeopleAtVenue extends StatefulWidget {
  const PeopleAtVenue({super.key});

  @override
  State<PeopleAtVenue> createState() => _PeopleAtVenueState();
}

class _PeopleAtVenueState extends State<PeopleAtVenue> {
  bool isFreeValid=false;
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
              child: IconButton(onPressed: (){
                Navigator.pop(context);
              }, icon: Icon(Icons.arrow_back_ios,size: 16,)),
            ),
          ),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center
          ,
          children: [
            Icon(Icons.location_on),
            TextView(text: " The Urban Loft",size: 14,weight: FontWeight.w500,typeFace: TypeFace.semiBold,),
          ],
        ),
        actions: [
          ChatNotificationIcon(height: 32,width: 32,color: AppColors.whiteF2,bubbleHeight: 10,bubbleWidth: 10,),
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
                child: Icon(FontAwesomeIcons.filter,size: 16,),
              ),
            ),
          )
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Image.asset("assets/images/door.png")),
          SizedBox(height: 15,),
          TextView(text: isFreeValid? "No More People!":"Free Profile Visits Over!",size: 32,),
          TextView(text: isFreeValid? "Wait for more people to come at venue, till\nthen buy a beer and enjoy!":"You can wait for 30 minutes to refresh or subscribe\nto get all profile visits.",size: 14,weight:FontWeight.w400,textAlign: TextAlign.center,color: AppColors.black33,),
          SizedBox(height: 30,),
          AppButton(
              text: isFreeValid? "CHECK MORE VENUES NEARBY":"CHECK SUBSCRIPTION PLANS",
              height: 56,
              width: 282,
              onPressed: () {
                // Add your verification logic here

              }
          ),
        ],
      ),
    );
  }
}
class ChatNotificationIcon extends StatelessWidget {
  final double height;
  final double width;
  final double bubbleWidth;
  final double bubbleHeight;
  final Color color;
  const ChatNotificationIcon({super.key, required this.height, required this.width, required this.color, required this.bubbleWidth, required this.bubbleHeight});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Center(
              child: Icon(
                Icons.chat_bubble_outline,
                size: 20,
                color: Colors.black,
              ),
            ),
            Positioned(
              top: 3,
              right: 3,
              child: Container(
                width: bubbleWidth,
                height: bubbleHeight,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    Color.fromRGBO(144,61, 129, 1),
                    Color.fromRGBO(185,60, 126, 1),
                    Color.fromRGBO(220,42, 117, 1),
                    Color.fromRGBO(236,37, 111, 1),
                    Color.fromRGBO(238,41, 100, 1),
                    Color.fromRGBO(238,58, 85, 1),
                    Color.fromRGBO(240,79, 71, 1),
                  ]),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}