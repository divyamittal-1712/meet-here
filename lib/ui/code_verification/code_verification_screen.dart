import 'dart:async';

import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/helpers/snack_bar_helper.dart';
import 'package:base_flutter/ui/code_verification/navigator/code_verification_navigator.dart';
import 'package:base_flutter/ui/code_verification/vm/code_veification_view_model.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/complete_profile/complete_profile.dart';
import 'package:base_flutter/ui/dashboard/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';

class CodeVerificationScreen extends StatefulWidget {
  final String? type;
  final String phoneNumber;
  final bool isEdit;
  const CodeVerificationScreen(
      {super.key,
       this.type,
      required this.phoneNumber,
      this.isEdit=false});

  @override
  State<CodeVerificationScreen> createState() => _CodeVerificationScreenState();
}

class _CodeVerificationScreenState
    extends BaseState<CodeVerificationScreen, CodeVerificationViewModel>
    implements CodeVerificationNavigator {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel.phoneNumber = widget.phoneNumber;
      viewModel.startCountdown();
    });
  }

  /*@override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg"),
          ),
        ),
        title:  Text(
          "CODE VERIFICATION",
          style: AppTextStyles.text5_16,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            SizedBox(height: MediaQuery.of(context).size.height * 0.12),
            Text("Verify Phone", style: AppTextStyles.text7_32),
            const SizedBox(height: 8),
            Text(
              "We have sent a verification code to your\nphone number ending with 983",
              style: AppTextStyles.text5_14,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 61),
              child: PinCodeTextField(
                length: 4,
                controller: otpController,
                obscureText: false,
                animationType: AnimationType.fade,
                keyboardType: TextInputType.number,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(8),
                  fieldHeight: 56,
                  fieldWidth: 56,
                  activeColor: Colors.deepPurple.shade100,
                  inactiveColor: Colors.grey.shade300,
                  selectedColor: Colors.deepPurple,
                ),
                animationDuration: const Duration(milliseconds: 300),
                enableActiveFill: false,
                onChanged: (value) {},
                onCompleted: (value) {
                  // pushPage(context: context, page: Settings());
                },
                appContext: context,
              ),
            ),

            const SizedBox(height: 16),

            _secondsRemaining > 0
                ? Text(
              "You can ask for new verification code in $_secondsRemaining sec",
              style: AppTextStyles.text5_14,
            )
                : TextButton(
              onPressed: resendCode,
              child: Text("Send Again", style: AppTextStyles.text7_14),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),

    );
  }*/

  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  @override
  Widget buildBody() {
    return Consumer<CodeVerificationViewModel>(
        builder: (context, viewModel, _) {
      return Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          leading: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg"),
            ),
          ),
          title: widget.isEdit
              ? Text(
                  "CODE VERIFICATION",
                  style: AppTextStyles.text5_16,
                )
              : null,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.02,
              ),
              widget.isEdit
                  ? SizedBox()
                  : Image.asset("assets/images/meet_here_image.png"),
              SizedBox(height: MediaQuery.of(context).size.height * 0.05),
              Text("Verify Phone",
                  style: widget.isEdit
                      ? AppTextStyles.text7_32
                      : AppTextStyles.text5_32),
              const SizedBox(height: 8),
              Text(
                viewModel.phoneNumber != null && viewModel.phoneNumber!.length >= 3
                    ? "We have sent a verification code to your\nphone number ending with ${viewModel.phoneNumber!.substring(viewModel.phoneNumber!.length - 3)}"
                    : "We have sent a verification code to your phone number",
                style: AppTextStyles.text5_14,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: PinCodeTextField(
                  length: 4,
                  controller: viewModel.otpController,
                  obscureText: false,
                  animationType: AnimationType.fade,
                  keyboardType: TextInputType.number,
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(8),
                    fieldHeight: 56,
                    fieldWidth: 56,
                    activeColor: Colors.deepPurple.shade100,
                    inactiveColor: AppColors.whiteE9,
                    selectedColor: Colors.deepPurple,
                  ),
                  animationDuration: const Duration(milliseconds: 300),
                  enableActiveFill: false,
                  onChanged: (value) {
                    viewModel.validateOtpLength(value);
                  },
                  onCompleted: (value) {
                    viewModel.isOtpValid
                        ? viewModel.callOtpVerifyApi(otp: value)
                        : null;
                    // pushPage(context: context, page: Settings());
                  },
                  appContext: context,
                ),
              ),
              const SizedBox(height: 16),
              // viewModel.secondsRemaining > 0
              //     ? Text(
              //         "You can ask for new verification code in ${viewModel.secondsRemaining} sec",
              //         style: AppTextStyles.text5_14,
              //       )
              //     : TextButton(
              //         onPressed: viewModel.resendCode,
              //         child: Text("Send Again", style: AppTextStyles.text7_14),
              //       ),
              viewModel.secondsRemaining > 0
                  ?  widget.isEdit?Text(
                      "You can ask for new verification code in ${viewModel.secondsRemaining} sec",
                      style: AppTextStyles.text5_14,
                    ):Text.rich(
                TextSpan(
                  text: "You can ask for new verification code in ",
                  style: AppTextStyles.text5_14,
                  children: [
                    TextSpan(
                      text: "${viewModel.secondsRemaining} ",
                      style: AppTextStyles.text5_14.copyWith(
                        color: AppColors.timeColor, // or any color you prefer
                      ),
                    ),
                    TextSpan(text: "sec",style: AppTextStyles.text5_14,)
                  ],
                ),
                textAlign: TextAlign.center,
              )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment
                          .center, // or .center based on your preference
                      children: [
                        widget.isEdit?SizedBox(): Text(
                          "Didn't receive the code?",
                          style: AppTextStyles.text5_14.copyWith(
                              color: AppColors
                                  .gray80), // or whatever style you prefer
                        ),
                        widget.isEdit? TextButton(
                          onPressed: viewModel.resendCode,
                          child: Text("Send Again",
                              style: AppTextStyles.text7_14),
                        ):TextButton(
                          onPressed: viewModel.resendCode,
                          child: Text("Send Again",
                              style: AppTextStyles.text7_14.copyWith(
                                  decoration: TextDecoration.underline)),
                        ),
                      ],
                    ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      );
    });
  }

  @override
  getNavigator() {
    return this;
  }

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.otpVerify;

  @override
  void loadPageData({value}) {}

  @override
  void navigateToPage(bool isComplete) {
    print("isComplete $isComplete");
    if (isComplete) {
      pushReplaceAll(widget: DashboardScreen());
    } else {
      pushReplace(widget: CompleteProfile());
    }
  }

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    return Future.value(true);
  }

  @override
  void onOTPResent(String message) {
    SnackBarHelper.showNewSuccessMessageDialog(context, message);
  }
  @override
  void dispose() {
    viewModel.otpController.dispose();
    super.dispose();
  }
}
