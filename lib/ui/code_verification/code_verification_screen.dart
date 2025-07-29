import 'dart:async';

import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/settings/settings.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../common/utils.dart';

class CodeVerificationScreen extends StatefulWidget {
  const CodeVerificationScreen({super.key});

  @override
  State<CodeVerificationScreen> createState() => _CodeVerificationScreenState();
}

class _CodeVerificationScreenState extends State<CodeVerificationScreen> {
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
  Widget build(BuildContext context) {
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
            child: const CircleAvatar(
              backgroundColor: Color(0xFFF1F1F8),
              radius: 16,
              child: Icon(Icons.arrow_back_ios, size: 16, color: Colors.black),
            ),
          ),
        ),
        title: const Text(
          "CODE VERIFICATION",
          style: TextStyle(fontSize: 14, color: Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 32),
            // const Text(
            //   "Verify Phone",
            //   style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            // ),
            TextView(text: "Verify Phone",weight: FontWeight.w700,size: 32,),
            const SizedBox(height: 8),
            // const Text(
            //   "We have sent a verification code to your\nphone number ending with 983",
            //   style: TextStyle(fontSize: 14, color: Colors.grey),
            //   textAlign: TextAlign.center,
            // ),
            TextView(text: "We have sent a verification code to your\nphone number ending with 983",size: 14,weight: FontWeight.w500,textAlign: TextAlign.center,color: AppColors.black33,),
            const SizedBox(height: 32),

            // OTP input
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
                onCompleted: (value){
                  // pushPage(context: context, page: Settings());
                },
                appContext: context,
              ),
            ),

            const SizedBox(height: 16),

            _secondsRemaining > 0
                ? Text(
              "You can ask for new verification code in $_secondsRemaining sec",
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            )
                : TextButton(
              onPressed: resendCode,
              child: const Text(
                "Send Again",
                style: TextStyle(
                  color: Color(0xFF514EA1),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
