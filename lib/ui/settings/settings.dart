import 'dart:typed_data';

import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/data/network/status.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/login/login_screen.dart';
import 'package:base_flutter/ui/scan%20qr/scanqr.dart';
import 'package:base_flutter/ui/settings/custom_tile.dart';
import 'package:base_flutter/ui/settings/navigator/settings_navigator.dart';
import 'package:base_flutter/ui/settings/vm/settings_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends BaseState<Settings,SettingsViewModel> implements SettingsNavigator {
  @override
  AppBarWidget? buildAppBar() {
    return null;
  }
  bool isNotificationSwitched=false;
  bool isLocationSwitched=false;
  @override
  void initState() {
    viewModel.getNotificationStatus();
    super.initState();
  }
  void showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          backgroundColor: Colors.white,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Icon Circle
                    Container(
                      height: 64,
                      width:64,
                      decoration:  BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.currentSubsContainer, // Yellow background
                      ),
                      child: SvgPicture.asset("assets/svgIcon/i.svg"),
                    ),
                    const SizedBox(height: 20),

                    // Title
                     Text(
                      'Delete Account',
                      style: AppTextStyles.text8_24,
                    ),

                    const SizedBox(height: 4),

                    // Subtitle
                     Text(
                      'Are you sure you want to delete\nyour account',
                      style: AppTextStyles.text4_14.copyWith(color: AppColors.gray80),
                      textAlign: TextAlign.center,

                    ),

                    const SizedBox(height: 24),

                    // DELETE Button
                    AppButton(text: "DELETE",width: 292,height: 49,onPressed: () async {
                      viewModel.callDeactivateAccountApi(type: 1);
                      Navigator.pop(context);
                      pushReplace(widget: LoginScreen());// Close dialog after pressing
                    },)
                  ],
                ),
              ),

              // Close (X) Button
              Positioned(
                top: 12,
                right: 12,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    height: 24,
                      width: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.whiteE9,

                      ),
                      child:  Icon(Icons.close, size: 20, color: AppColors.white)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }void showDeactivateAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          backgroundColor: Colors.white,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Icon Circle
                    Container(
                      height: 64,
                      width: 64,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.currentSubsContainer,
                      ),
                      child: SvgPicture.asset("assets/svgIcon/i.svg"),
                    ),
                    const SizedBox(height: 20),

                    // Title
                    Text(
                      'Deactivate Account',
                      style: AppTextStyles.text8_24,
                    ),
                    const SizedBox(height: 4),

                    // Subtitle
                    Text(
                      'Are you sure you want to deactivate\nyour account',
                      style: AppTextStyles.text4_14.copyWith(color: AppColors.gray80),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),

                    // DEACTIVATE Button with logic
                    AppButton(
                      text: "DEACTIVATE",
                      width: 292,
                      height: 49,
                      onPressed: () async {
                        viewModel.callDeactivateAccountApi(type: 0);
                        Navigator.pop(context);
                        pushReplace(widget: LoginScreen());// Close dialog after pressing
                      },
                    )
                  ],
                ),
              ),

              // Close (X) Button
              Positioned(
                top: 12,
                right: 12,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    height: 24,
                    width: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.whiteE9,
                    ),
                    child: Icon(Icons.close, size: 20, color: AppColors.white),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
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
            child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg")
          ),
        ),
        title: Text("SETTINGS",style: AppTextStyles.text5_16.copyWith(color: AppColors.black),)
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30,),
        CustomTile(
          leading: SvgPicture.asset("assets/svgIcon/bell.svg"),
          title: "Notification",
          trailing: Consumer<SettingsViewModel>(
            builder: (_, vm, __) => Switch(
              value: vm.isNotificationEnabled,
              onChanged: (value) async {
                print("Switch toggled: $value");

                await vm.callNotificationToggleApi();

                final response = vm.notificationToggleResponse;
                if (response.status == Status.ERROR) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Error: ${response.message}")),
                  );
                }
              },
              activeColor: Colors.white,
              activeTrackColor: AppColors.primaryColor,
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: Colors.grey,
            ),
          ),

            ),
            SizedBox(height: 20,),
            CustomTile(leading: SvgPicture.asset("assets/svgIcon/location-black.svg"), title: "Location Permission", trailing: Switch(
              value: isLocationSwitched,
              onChanged: (value) {
                setState(() {
                  isLocationSwitched = value;
                });
              },
              activeColor: Colors.white, // Thumb color when ON
              activeTrackColor: AppColors.primaryColor, // Track color when ON
              inactiveThumbColor: Colors.white, // Thumb color when OFF
              inactiveTrackColor: Colors.grey, // Track color when OFF
            ),),
            SizedBox(height: 20,),
            CustomTile(leading: SvgPicture.asset("assets/svgIcon/user-warning.svg"), title: "Deactivate Account",
              trailing: Icon(Icons.arrow_forward_ios,color: AppColors.black33,size: 14,),
              subtitle: "It will get temporary inactive",
              onTap: (){
                showDeactivateAccountDialog(context);
              },
            ),SizedBox(height: 20,),
            CustomTile(leading: SvgPicture.asset("assets/svgIcon/delete.svg"), title: "Delete Account",
              trailing: Icon(Icons.arrow_forward_ios,color: AppColors.black33,size: 14,),
              subtitle: "All your data will be lost",
              onTap: () => showDeleteAccountDialog(context),
            ),
          ],
        ),
      ),
    );
  }
  @override
  getNavigator() {
    return this;
  }

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.settings;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    throw UnimplementedError();
  }
}
