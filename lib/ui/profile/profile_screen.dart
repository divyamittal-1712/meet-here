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
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),

              // Close button and title
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:  [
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
                        ),
                      ),
                    ),
                  ),
                  TextView(
                    text: "MY CONTACT",
                    size: 20,
                    weight: FontWeight.w700,
                  ),
                  SizedBox(width: 24), // To balance the close icon
                ],
              ),

              const SizedBox(height: 32),

              // Phone number label
               Align(
                alignment: Alignment.centerLeft,
                child: TextView(
                  text: "Phone Number",
                  size: 14,
                  weight: FontWeight.w500,
                  color: AppColors.gray80,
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
              Row(
                children: [
                  TextView(text: "+44",size: 14,weight: FontWeight.w400,),
                  SizedBox(width: 10,),
                  TextView(text: "4072 379 323",size: 14,weight: FontWeight.w700,),
                ],
              ),

              const SizedBox(height: 40),

              // Edit Details Button
              AppButton(text: "Edit Details",onPressed: (){
                pop();
                Future.delayed(const Duration(milliseconds: 500),(){
                  push(widget: EditContactScreen());
                });
              },height: 56,width: 370,)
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
                            child: Image.asset("assets/images/user_image.png"),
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
                            child: Icon(
                              Icons.edit,
                              color: AppColors.primaryColor,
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
                              color: AppColors.primaryColor,
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width / 60,
                            ),
                            TextView(
                              text: "4072 379 323",
                              weight: FontWeight.w700,
                              size: 14,
                              color: AppColors.primaryColor,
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
                            push(widget: CompleteProfile(isEditMode: true,));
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
                child: TextView(
                  text: "Quick Links",
                  color: AppColors.gray80,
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
                  color: AppColors.white,
                ),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true, // allows full height
                    backgroundColor: Colors
                        .transparent, // make the background transparent so you can control the sheet's look
                    builder: (context) {
                      return ProfileBottomSheet(onTap: () {
                        push(widget: CompleteProfile(isEditMode: true,));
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
                  color: AppColors.white,
                ),
                onTap: () {
                  showContactBottomSheet(context);
                },
              ),
              ProfileIntoListWidget(
                title: "Manage Subscription",
                subTitle: "View billing and plans",
                image: Image.asset("assets/images/crown.png"),
                onTap: () {
                  push(widget: Subscription());
                },
              ),
              ProfileIntoListWidget(
                title: "Settings",
                subTitle: "App Preferences",
                icon: Icon(
                  Icons.settings_outlined,
                  color: AppColors.white,
                  size: 20,
                ),
                onTap: () {
                  push(widget: Settings());
                },
              ),
              ProfileIntoListWidget(
                title: "Legal and Info",
                subTitle: "Help, Contact, Privacy, etc.",
                image: Image.asset("assets/images/shield.png"),
                onTap: () {
                  push(widget: LegalAndInfo());
                },
              ),
            ],
          ),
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
