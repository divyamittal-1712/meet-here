// ignore_for_file: deprecated_member_use

import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/prompt%20screen/prompt_screen.dart';
import 'package:base_flutter/ui/scan%20qr/navigator/scanqr_navigator.dart';
import 'package:base_flutter/ui/scan%20qr/vm/scanqr_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ScanQr extends StatefulWidget {
  const ScanQr({super.key});

  @override
  State<ScanQr> createState() => _ScanQrState();
}

class _ScanQrState extends BaseState<ScanQr, ScanQrViewModel>
    implements ScanQrNavigator {
  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  @override
  Widget buildBody() {
    void showQrDialog(BuildContext context, {required bool isSuccess}) {
      showDialog(
        context: context,
        barrierDismissible: true,
        builder: (_) {
          return Dialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            backgroundColor: Colors.white,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Icon Circle
                      Container(
                        height: 64,
                        width: 64,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSuccess
                              ? AppColors.greenColor
                              : AppColors.errorRed,
                        ),
                        child: isSuccess
                            ? Padding(
                                padding: const EdgeInsets.all(17.0),
                                child: SvgPicture.asset(
                                    "assets/svgIcon/style_tick.svg"),
                              )
                            : SvgPicture.asset("assets/svgIcon/i2.svg"),
                      ),
                      const SizedBox(height: 20),

                      // Title
                      Text(
                        isSuccess
                            ? 'Checked In\nSuccessfully!'
                            : 'Invalid QR Code',
                        style: AppTextStyles.text80_24,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),

                      // Subtitle
                      if (isSuccess)
                        Column(
                          children: [
                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                style: AppTextStyles.text4_14
                                    .copyWith(color: AppColors.gray80),
                                children: [
                                  const TextSpan(
                                      text:
                                          'Start exploring and start connecting\nto people at '),
                                  TextSpan(
                                    text: 'Urban Loft!',
                                    style: AppTextStyles.text5_14
                                        .copyWith(color: AppColors.gray80),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 16),
                            if (isSuccess)
                              Container(
                                height: 1,
                                width: 262,
                                decoration: BoxDecoration(
                                    gradient: LinearGradient(colors: [
                                  Color.fromRGBO(255, 255, 255, 1),
                                  Color.fromRGBO(175, 31, 36, 1),
                                  Color.fromRGBO(255, 255, 255, 1)
                                ])),
                              ),
                            const SizedBox(height: 16),
                            // Avatar List
                            Center(
                              child: SizedBox(
                                height: 40,
                                width: 26 + (13 * 16),
                                child: Stack(
                                  children: List.generate(14, (index) {
                                    final imageNames = [
                                      "one.jpg",
                                      "two.jpg",
                                      "three.jpg"
                                    ];
                                    return Positioned(
                                      left: index * 16.0,
                                      // Adjusted for tighter overlap
                                      child: Container(
                                        width: 26,
                                        height: 26,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              color: Colors.white, width: 2),
                                        ),
                                        child: CircleAvatar(
                                          radius: 13, // half of 26
                                          backgroundImage: AssetImage(
                                              "assets/images/${imageNames[index % 3]}"),
                                          backgroundColor: Colors.grey.shade200,
                                        ),
                                      ),
                                    );
                                  }),
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),
                            Text(
                              '57 people are already here—just one\n“hello” away from your next new\nfriend! Dive in and make a connection!',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.text5_14
                                  .copyWith(color: AppColors.gray80),
                            ),
                            const SizedBox(height: 30),
                            Text(
                              'Be respectful and friendly',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.text4_12.copyWith(
                                  color: AppColors.gray80.withOpacity(0.75)),
                            ),
                          ],
                        )
                      else
                        Text(
                          'Please try again or ask someone\nfor better clarity',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.text4_14
                              .copyWith(color: AppColors.gray80),
                        ),

                      const SizedBox(height: 14),

                      // Action Button
                      AppButton(
                        text: isSuccess ? "START CONNECTING" : "TRY AGAIN",
                        width: 292,
                        height: 49,
                        onPressed: () => Navigator.pop(context),
                        iconPath:
                            isSuccess ? "assets/svgIcon/connect.svg" : null,
                      ),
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
                      child:
                          Icon(Icons.close, size: 20, color: AppColors.white),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    }

    void showConnectionRequestDialog(BuildContext context) {
      showDialog(
        context: context,
        barrierDismissible: true,
        builder: (_) {
          return Dialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            backgroundColor: Colors.white,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 20,
                      ),
                      // User avatar
                      ClipOval(
                        child: Image.asset(
                          "assets/images/one.jpg",
                          height: 36,
                          width: 36,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Message
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                                text: "Emily ",
                                style: AppTextStyles.text5_14Semi
                                    .copyWith(color: AppColors.black)),
                            TextSpan(
                                text: "sent a connection\nrequest.",
                                style: AppTextStyles.text4_14
                                    .copyWith(color: AppColors.black)),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 16),

                      // Prompt
                      Text(
                        "“Let's Dance”",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          foreground: Paint()
                            ..shader = LinearGradient(
                              colors: <Color>[
                                Color.fromRGBO(144, 61, 129, 1),
                                Color.fromRGBO(185, 60, 126, 1),
                                Color.fromRGBO(220, 42, 117, 1),
                                Color.fromRGBO(236, 37, 111, 1),
                                Color.fromRGBO(238, 41, 100, 1),
                                Color.fromRGBO(238, 58, 85, 1),
                                Color.fromRGBO(240, 79, 71, 1),
                              ],
                            ).createShader(
                                Rect.fromLTWH(0.0, 0.0, 200.0, 30.0)),
                          fontFamily: "Sf_Pro_Text_Bold",
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // View Profile
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                              side: BorderSide(color: AppColors.listTileColor),
                            ),
                            onPressed: () {},
                            child: Text(
                              "VIEW PROFILE",
                              style: AppTextStyles.text5_14
                                  .copyWith(color: AppColors.primaryColor),
                            ),
                          ),
                          const SizedBox(width: 12),

                          // Accept Button
                          GestureDetector(
                            onTap: () => push(widget: PromptScreen()),
                            child: Container(
                              height: 52,
                              width: 130,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: AppColors.greenColor,
                                borderRadius: BorderRadius.circular(43),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset("assets/svgIcon/like.svg"),
                                  SizedBox(width: 5),
                                  Text(
                                    "ACCEPT",
                                    style: AppTextStyles.text7_14
                                        .copyWith(color: AppColors.white),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Close Button
                  Positioned(
                    top: -20,
                    right: -12,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: 20,
                        width: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.whiteE9,
                        ),
                        child:
                            Icon(Icons.close, size: 20, color: AppColors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    }

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: AppButton(
          text: "Show Dialog",
          onPressed: () => showConnectionRequestDialog(
            context,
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
  PageIdentifier getPageIdentifier() => PageIdentifier.scanQr;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    throw UnimplementedError();
  }
}
