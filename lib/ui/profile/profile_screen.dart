import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/Legal%20and%20Info/legal_and_info.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/button.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/complete_profile/complete_profile.dart';
import 'package:base_flutter/ui/contact/edit_contact_screen.dart';
import 'package:base_flutter/ui/profile/vm/profile_view_model.dart';
import 'package:base_flutter/ui/profile/widgets/profile_bottom_sheet.dart';
import 'package:base_flutter/ui/profile/widgets/profile_into_list_widget.dart';
import 'package:base_flutter/ui/settings/settings.dart';
import 'package:base_flutter/ui/subscription/subscription.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import 'edit_profile_screen.dart';
import 'navigator/profile_navigator.dart';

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

  void showContactBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
            top: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag indicator
              Container(
                width: 66,
                height: 5,
                decoration: BoxDecoration(
                  color: AppColors.listTileColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),

              // Close button and title
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.close,
                          color: AppColors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                  Text(
                    "MY CONTACT",
                    style: AppTextStyles.text7_20B
                        .copyWith(color: AppColors.black),
                  ),
                  SizedBox(width: 24), // To balance the close icon
                ],
              ),

              const SizedBox(height: 32),

              // Phone number label
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Phone Number*",
                  style: AppTextStyles.text5_14,
                ),
              ),

              const SizedBox(height: 8),

              // Phone number text
              // const Align(
              //   alignment: Alignment.centerLeft,
              //   child: Text(
              //     '+44 4072 379 323',
              //     style: TextStyle(
              //       fontSize: 16,
              //       fontWeight: FontWeight.w700,
              //       color: Colors.black,
              //     ),
              //   ),
              // ),
              Align(
                alignment: Alignment.topLeft,
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '+44 ',
                        style: AppTextStyles.text4_14.copyWith(
                          color: AppColors.black33,
                        ),
                      ),
                      TextSpan(
                          text: '4072 379 323',
                          style: AppTextStyles.text7_14
                              .copyWith(color: AppColors.black33)),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Edit Details Button
              AppButton(
                text: "EDIT DETAILS",
                onPressed: () {
                  push(widget: EditContactScreen());
                },
                height: 56,
                width: 370,
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Widget buildBody() {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final outerCircleSize = screenWidth * 0.25;
    final editIconSize = screenWidth * 0.1;
    return Consumer<ProfileViewModel>(builder: (context, viewModel, _) {
      return LayoutBuilder(
        builder: (context, constraints) => Container(
          width: constraints.maxWidth,
          height: constraints.maxHeight,
          child: SingleChildScrollView(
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
                              border: Border.all(color: AppColors.whiteE9),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child:
                                  Image.asset("assets/images/user_image.png"),
                            ),
                          ),
                          Container(
                            height: editIconSize,
                            width: editIconSize,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.white,
                            ),
                            child: Center(
                                child: SvgPicture.asset(
                                    "assets/svgIcon/pencil.svg")),
                          )
                        ],
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width / 30,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${viewModel.firstName} ${viewModel.lastName}",
                            style: AppTextStyles.text7_22,
                          ),
                          Row(
                            children: [
                              Text(
                                "+44",
                                style: AppTextStyles.text4_14,
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width / 60,
                              ),
                              Text(
                                "4072 379 323",
                                style: AppTextStyles.text7_14,
                              ),
                            ],
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height / 80,
                          ),
                          Button(
                            title: "Edit Profile",
                            color: AppColors.primaryColor,
                            textColor: AppColors.white,
                            fontSize: 14,
                            fontFamily: "SFPro",
                            fontWeight: FontWeight.w500,
                            onClick: () {
                              push(
                                  widget: CompleteProfile(
                                isEditMode: true,
                                    response: viewModel.userProfileResponseDetails,
                              ));
                            },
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
                  child: Text(
                    "Quick Links",
                    style: AppTextStyles.text5_14,
                  ),
                ),
                ProfileIntoListWidget(
                  title: "My Profile",
                  subTitle: "View and Edit Profile",
                  image: SvgPicture.asset("assets/svgIcon/user.svg"),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      // allows full height
                      backgroundColor: Colors.transparent,
                      // make the background transparent so you can control the sheet's look
                      builder: (context) {
                        return ProfileBottomSheet(
                            response: viewModel.userProfileResponseDetails,
                            onTap: () {
                              push(
                                  widget: CompleteProfile(
                                isEditMode: true,
                                    response: viewModel.userProfileResponseDetails,
                              ));
                            }); // your custom sheet
                      },
                    );
                  },
                ),
                ProfileIntoListWidget(
                  title: "My Contact",
                  subTitle: "Manage your contact detail",
                  image: SvgPicture.asset("assets/svgIcon/phone.svg"),
                  onTap: () {
                    showContactBottomSheet(context);
                  },
                ),
                ProfileIntoListWidget(
                  title: "Manage Subscription",
                  subTitle: "View billing and plans",
                  image: SvgPicture.asset("assets/svgIcon/crown.svg"),
                  onTap: () {
                    push(widget: Subscription());
                  },
                ),
                ProfileIntoListWidget(
                  title: "Settings",
                  subTitle: "App Preferences",
                  image: SvgPicture.asset("assets/svgIcon/settings.svg"),
                  onTap: () {
                    push(widget: Settings());
                  },
                ),
                ProfileIntoListWidget(
                  title: "Legal and Info",
                  subTitle: "Help, Contact, Privacy, etc.",
                  image: SvgPicture.asset("assets/svgIcon/shield.svg"),
                  onTap: () {
                    push(widget: LegalAndInfo());
                  },
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  @override
  getNavigator() => this;

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.moversPackers;

  @override
  void loadPageData({value}) {
    viewModel.callGetUserProfileApi();
  }

  @override
  Future<bool> provideOnWillPopScopeCallBack() => Future.value(true);

  List<Widget> getBulletItems() {
    var list = <Widget>[];

    return list;
  }
}
