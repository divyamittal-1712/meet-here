import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/button.dart';
import 'package:base_flutter/ui/common/profile/edit_profile_screen.dart';
import 'package:base_flutter/ui/common/profile/navigator/movers_packers_navigator.dart';
import 'package:base_flutter/ui/common/profile/widgets/profile_bottom_sheet.dart';
import 'package:base_flutter/ui/common/profile/widgets/profile_into_list_widget.dart';
import 'package:base_flutter/ui/common/profile/vm/profile_view_model.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends BaseState<ProfileScreen, ProfileViewModel>
    implements ProfileNavigator {
  @override
  AppBarWidget buildAppBar() {
    return AppBarWidget(
      scaffoldKey,
      title: "PROFILE",
    );
  }

  @override
  Widget buildBody() {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final outerCircleSize = screenWidth * 0.25;
    final editIconSize = screenWidth * 0.1;
    return LayoutBuilder(
      builder: (context, constraints) => Container(
        width: constraints.maxWidth,
        height: constraints.maxHeight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        height: outerCircleSize,
                        width: outerCircleSize,
                        decoration: BoxDecoration(
                          border: Border.all(color: borderColor),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Image.asset("assets/images/user_image.png"),
                        ),
                      ),
                      Container(
                        height: editIconSize,
                        width: editIconSize,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: editProfileContainerColor,
                        ),
                        child: Center(
                          child: Icon(
                            Icons.edit,
                            color: appThemeColor,
                            size: editIconSize *
                                0.5, // icon size ~50% of container
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width / 30,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextView(
                        text: "Michelle Marsh",
                        weight: FontWeight.w700,
                        size: 22,
                      ),
                      Row(
                        children: [
                          TextView(
                            text: "+44",
                            weight: FontWeight.w400,
                            size: 14,
                            color: appThemeColor,
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width / 60,
                          ),
                          TextView(
                            text: "4072 379 323",
                            weight: FontWeight.w700,
                            size: 14,
                            color: appThemeColor,
                          ),
                        ],
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height / 80,
                      ),
                      Button(
                        title: "Edit Profile",
                        color: appThemeColor,
                        textColor: editProfileContainerColor,
                        fontSize: 14,
                        fontFamily: "SFPro",
                        fontWeight: FontWeight.w500,
                        onClick: () {},
                        height: 37,
                        width: 102,
                      )
                    ],
                  )
                ],
              ),
            ),
            SizedBox(
              height: screenHeight / 20,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: TextView(
                text: "Quick Links",
                color: textColor,
                weight: FontWeight.w500,
                typeFace: TypeFace.medium,
                size: 14,
              ),
            ),
            ProfileIntoListWidget(
              title: "My Profile",
              subTitle: "View and Edit Profile",
              icon: Icon(
                Icons.person_outline,
                size: 20,
                color: editProfileContainerColor,
              ),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true, // allows full height
                  backgroundColor: Colors
                      .transparent, // make the background transparent so you can control the sheet's look
                  builder: (context) {
                    return ProfileBottomSheet(onTap: () {
                      push(widget: EditProfileScreen());
                    }); // your custom sheet
                  },
                );
              },
            ),
            ProfileIntoListWidget(
              title: "My Contact",
              subTitle: "Manage your contact detail",
              icon: Icon(
                Icons.call_outlined,
                size: 20,
                color: editProfileContainerColor,
              ),
              onTap: () {},
            ),
            ProfileIntoListWidget(
              title: "Manage Subscription",
              subTitle: "View billing and plans",
              image: Image.asset("assets/images/crown.png"),
              onTap: () {},
            ),
            ProfileIntoListWidget(
              title: "Settings",
              subTitle: "App Preferences",
              icon: Icon(
                Icons.settings_outlined,
                color: editProfileContainerColor,
                size: 20,
              ),
              onTap: () {},
            ),
            ProfileIntoListWidget(
              title: "Legal and Info",
              subTitle: "Help, Contact, Privacy, etc.",
              image: Image.asset("assets/images/shield.png"),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  @override
  getNavigator() => this;

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.moversPackers;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() => Future.value(true);

  List<Widget> getBulletItems() {
    var list = <Widget>[];

    return list;
  }
}
