import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/button.dart';
import 'package:base_flutter/ui/common/mover_packers/navigator/movers_packers_navigator.dart';
import 'package:base_flutter/ui/common/mover_packers/vm/movers_packers_view_model.dart';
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
    return LayoutBuilder(
      builder: (context, constraints) => Container(
        width: constraints.maxWidth,
        height: constraints.maxHeight,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        height: 100,
                        width: 100,
                        decoration: BoxDecoration(
                            border: Border.all(color: borderColor),
                            shape: BoxShape.circle),
                        child: Center(
                          child: Image.asset("assets/images/user_image.png"),
                        ),
                      ),
                      Container(
                        height: 37,
                        width: 37,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: editProfileContainerColor,
                        ),
                        child: Center(
                          child: Icon(
                            Icons.edit,
                            color: appThemeColor,
                            size: 20,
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
                      Button(
                        title: "Edit Profile",
                        onClick: () {},
                        color: appThemeColor,
                        fontFamily: "SF Pro",
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      )
                    ],
                  )
                ],
              ),
            )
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
