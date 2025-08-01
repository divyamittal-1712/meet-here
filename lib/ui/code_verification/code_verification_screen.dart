import 'dart:async';

import 'package:base_flutter/base/base_navigator.dart';
import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/code_verification/navigator/code_verification_navigator.dart';
import 'package:base_flutter/ui/code_verification/vm/code_veification_view_model.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/settings/settings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../common/utils.dart';

class CodeVerificationScreen extends StatefulWidget {
  const CodeVerificationScreen({super.key});

  @override
  State<CodeVerificationScreen> createState() => _CodeVerificationScreenState();
}

class _CodeVerificationScreenState extends BaseState<CodeVerificationScreen,CodeVerificationViewModel> implements CodeVerificationNavigator {
  @override
  AppBarWidget? buildAppBar() {
    return null;
  }
  TextEditingController otpController = TextEditingController();
  int _secondsRemaining = 30;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    startCountdown();
  }

  void startCountdown() {
    _secondsRemaining = 30;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        timer.cancel();
      } else {
        setState(() {
          _secondsRemaining--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    otpController.dispose();
    super.dispose();
  }

  void resendCode() {
    startCountdown();
    // TODO: trigger resend logic here
  }
  @override
  Widget buildBody( ) {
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
  }
  @override
  getNavigator() {
    return this;
  }

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.codeVerification;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    throw UnimplementedError();
  }
}
