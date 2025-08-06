import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/data/network/status.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/helpers/snack_bar_helper.dart';
import 'package:base_flutter/ui/Legal%20and%20Info/legal_and_info.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/button.dart';
import 'package:base_flutter/ui/common/progress_bar.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/common/utils.dart';
import 'package:base_flutter/ui/complete_profile/complete_profile.dart';
import 'package:base_flutter/ui/contact/edit_contact_screen.dart';
import 'package:base_flutter/ui/login/login_screen.dart';
import 'package:base_flutter/ui/profile/vm/profile_view_model.dart';
import 'package:base_flutter/ui/profile/widgets/profile_bottom_sheet.dart';
import 'package:base_flutter/ui/profile/widgets/profile_into_list_widget.dart';
import 'package:base_flutter/ui/settings/settings.dart';
import 'package:base_flutter/ui/subscription/subscription.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../common/loader_helper.dart';
import 'edit_profile_screen.dart';
import 'navigator/profile_navigator.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends BaseState<ProfileScreen, ProfileViewModel>
    implements ProfileNavigator {
  bool _isLoggingOut = false;
  bool _isUploadingImage = false;

  @override
  AppBarWidget buildAppBar() {
    return AppBarWidget(
      scaffoldKey,
      title: "PROFILE",
      onTap: () async {
        if (_isLoggingOut) return; // Prevent multiple taps

        setState(() {
          _isLoggingOut = true;
        });

        await viewModel.callLogoutApi();

        if (mounted) {
          setState(() {
            _isLoggingOut = false;
          });
        }
      },
    );
  }

  void showContactBottomSheet(BuildContext context, String phoneNumber) {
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
                          text: phoneNumber,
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

  Future<void> showImageSourcePicker(
      BuildContext context, ProfileViewModel viewModel) async {
    final ImageSource? source = await showModalBottomSheet<ImageSource>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SizedBox(
        height: 200,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text("Select Image",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text("Take Photo"),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text("Choose from Gallery"),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );

    if (source != null) {
      setState(() {
        _isUploadingImage = true;
      });

      try {
        // await viewModel.pickAndUploadProfileImage(source);
        // Simulate image upload for now
        await Future.delayed(Duration(seconds: 2));
      } finally {
        if (mounted) {
          setState(() {
            _isUploadingImage = false;
          });
        }
      }
    }
  }

  @override
  Widget buildBody() {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final outerCircleSize = screenWidth * 0.25;
    final editIconSize = screenWidth * 0.1;

    return Consumer<ProfileViewModel>(builder: (context, viewModel, _) {
      // Show full screen loading for initial profile load
      // if (viewModel.isLoading && viewModel.firstName.isEmpty) {
      //   return Center(
      //     child: Column(
      //       mainAxisAlignment: MainAxisAlignment.center,
      //       children: [
      //         CircularProgressIndicator(
      //           valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryColor),
      //         ),
      //         SizedBox(height: 16),
      //         Text(
      //           "Loading Profile...",
      //           style: AppTextStyles.text5_14.copyWith(
      //             color: AppColors.gray80,
      //           ),
      //         ),
      //       ],
      //     ),
      //   );
      // }

      return Stack(
        children: [LayoutBuilder(
          builder: (context, constraints) => SizedBox(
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
                                child: Stack(
                                  children: [
                                    // Profile image
                                    viewModel.profileImage.isNotEmpty
                                        ? ClipOval(
                                            child: Image.network(
                                              viewModel.profileImage,
                                              width: 80,
                                              height: 80,
                                              fit: BoxFit.cover,
                                              errorBuilder:
                                                  (context, error, stackTrace) {
                                                return Image.asset(
                                                  "assets/images/user_image.png",
                                                  width: outerCircleSize,
                                                  height: outerCircleSize,
                                                  fit: BoxFit.cover,
                                                );
                                              },
                                            ),
                                          )
                                        : Image.asset(
                                            "assets/images/user_image.png",
                                            width: outerCircleSize,
                                            height: outerCircleSize,
                                            fit: BoxFit.cover,
                                          ),
        
                                    // Image upload loading overlay
                                    if (_isUploadingImage)
                                      Positioned.fill(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color:
                                                Colors.black.withOpacity(0.5),
                                            shape: BoxShape.circle,
                                          ),
                                          child: Center(
                                            child: SizedBox(
                                              width: 30,
                                              height: 30,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 3,
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                        Color>(AppColors.white),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
        
                            // Edit button
                            GestureDetector(
                              onTap: _isUploadingImage
                                  ? null
                                  : () {
                                      showImageSourcePicker(context, viewModel);
                                    },
                              child: Container(
                                height: editIconSize,
                                width: editIconSize,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: _isUploadingImage
                                      ? AppColors.gray80
                                      : AppColors.white,
                                ),
                                child: Center(
                                  child: _isUploadingImage
                                      ? SizedBox(
                                          width: 16,
                                          height: 16,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                    AppColors.white),
                                          ),
                                        )
                                      : SvgPicture.asset(
                                          "assets/svgIcon/pencil.svg"),
                                ),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width / 30,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Show loading or name
                              viewModel.isLoading && viewModel.firstName.isEmpty
                                  ? Container(
                                      height: 24,
                                      width: 150,
                                      decoration: BoxDecoration(
                                        color: AppColors.whiteE9,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    )
                                  : Text(
                                      "${viewModel.firstName} ${viewModel.lastName}",
                                      style: AppTextStyles.text7_22,
                                    ),
                              SizedBox(height: 4),
        
                              // Show loading or phone
                              viewModel.isLoading &&
                                      viewModel.phoneNumber.isEmpty
                                  ? Container(
                                      height: 16,
                                      width: 120,
                                      decoration: BoxDecoration(
                                        color: AppColors.whiteE9,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    )
                                  : Row(
                                      children: [
                                        Text(
                                          "+44",
                                          style: AppTextStyles.text4_14,
                                        ),
                                        SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width /
                                              60,
                                        ),
                                        Text(
                                          viewModel.phoneNumber,
                                          style: AppTextStyles.text7_14,
                                        ),
                                      ],
                                    ),
                              SizedBox(
                                height: MediaQuery.of(context).size.height / 80,
                              ),
        
                              // Edit Profile Button
                              Button(
                                title: "Edit Profile",
                                color: viewModel.isLoading
                                    ? AppColors.gray80
                                    : AppColors.primaryColor,
                                textColor: AppColors.white,
                                fontSize: 14,
                                fontFamily: "SFPro",
                                fontWeight: FontWeight.w500,
                                onClick: () {
                                  // Check loading state inside the function instead of conditionally assigning null
                                  if (!viewModel.isLoading) {
                                    push(
                                        widget: CompleteProfile(
                                      isEditMode: true,
                                      response:
                                          viewModel.userProfileResponseDetails,
                                    ));
                                  }
                                },
                                height: 37,
                                width: 102,
                              )
                            ],
                          ),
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
        
                  // Show loading shimmer for quick links or actual content
                  if (viewModel.isLoading && viewModel.firstName.isEmpty)
                    ...List.generate(5, (index) => _buildLoadingListItem())
                  else ...[
                    ProfileIntoListWidget(
                      title: "My Profile",
                      subTitle: "View and Edit Profile",
                      image: SvgPicture.asset("assets/svgIcon/user.svg"),
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (context) {
                            return ProfileBottomSheet(
                                response: viewModel.userProfileResponseDetails,
                                onTap: () {
                                  push(
                                      widget: CompleteProfile(
                                    isEditMode: true,
                                    response:
                                        viewModel.userProfileResponseDetails,
                                  ));
                                });
                          },
                        );
                      },
                    ),
                    ProfileIntoListWidget(
                      title: "My Contact",
                      subTitle: "Manage your contact detail",
                      image: SvgPicture.asset("assets/svgIcon/phone.svg"),
                      onTap: () {
                        final viewModel = Provider.of<ProfileViewModel>(context,
                            listen: false);
                        showContactBottomSheet(context, viewModel.phoneNumber);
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
        
                  // Add some bottom padding
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
          if (viewModel.postProfileResponse.status == Status.LOADING)
            Positioned.fill(
              child: Container(
                color: Colors.white.withOpacity(0.7),
                child:  Center(
                  child: LoadingHelper.buildLoadingWidget(),
                ),
              ),
            ),
      ]);
    });
  }

  // Loading shimmer for list items
  Widget _buildLoadingListItem() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.whiteE9,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 16,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.whiteE9,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                SizedBox(height: 8),
                Container(
                  height: 12,
                  width: 200,
                  decoration: BoxDecoration(
                    color: AppColors.whiteE9,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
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

  @override
  void onLogoutSuccess(String message) {
    if (mounted) {
      setState(() {
        _isLoggingOut = false;
      });
    }
    SnackBarHelper.showNewSuccessMessageDialog(context, message);
  }

  @override
  void onError(String message) {
    if (mounted) {
      setState(() {
        _isLoggingOut = false;
        _isUploadingImage = false;
      });
    }
    SnackBarHelper.showNewErrorMessageDialog(context, message);
  }

  @override
  void navigateToLogin() {
    pushReplace(widget: LoginScreen());
  }

  @override
  void onImageUpdate(String message) {
    if (mounted) {
      setState(() {
        _isUploadingImage = false;
      });
    }
    SnackBarHelper.showNewSuccessMessageDialog(context, message);
  }
}
