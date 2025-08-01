import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/people%20at%20venue/chat_icon.dart';
import 'package:base_flutter/ui/people%20at%20venue/navigator/people_at_venue_navigator.dart';
import 'package:base_flutter/ui/people%20at%20venue/vm/people_at_venue_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../constants/app_text_style.dart';

class PeopleAtVenue extends StatefulWidget {
  const PeopleAtVenue({super.key});

  @override
  State<PeopleAtVenue> createState() => _PeopleAtVenueState();
}

class _PeopleAtVenueState extends BaseState<PeopleAtVenue,PeopleAtVenueViewModel> implements PeopleAtVenueNavigator {
  bool isFreeValid = false;
  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  // Initialize as empty or a default value
  @override
  Widget buildBody() {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg"),
            )),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset("assets/svgIcon/location_fill.svg"),
            Text(
              " The Urban Loft",
              style:
                  AppTextStyles.text5_14Semi.copyWith(color: AppColors.black),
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
          Text(
            isFreeValid ? "No More People!" : "Free Profile Visits Over!",
            style: AppTextStyles.text5_32,
          ),
          Text(
            isFreeValid
                ? "Wait for more people to come at venue, till\nthen buy a beer and enjoy!"
                : "You can wait for 30 minutes to refresh or subscribe\nto get all profile visits.",
            textAlign: TextAlign.center,
            style: AppTextStyles.text4_14.copyWith(color: AppColors.black33),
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
  @override
  getNavigator() {
    return this;
  }

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.peopleAtVenue;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    throw UnimplementedError();
  }
}


