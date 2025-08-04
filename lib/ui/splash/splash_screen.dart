import 'dart:async';
import 'dart:io';

import 'package:base_flutter/helpers/mixin/auth_mixin.dart';
import 'package:base_flutter/ui/common/utils.dart';
import 'package:base_flutter/ui/dashboard/dashboard_screen.dart';
import 'package:base_flutter/ui/introduction_screen/intro_first_screen.dart';
import 'package:base_flutter/ui/login/login_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final _authHelper = AuthHelper();
  @override
  void initState() {
    if (Platform.isAndroid) {
      Timer(const Duration(seconds: 3), () async {
        checkNavigation(context);
      });
    } else {
      Timer(const Duration(seconds: 2), () {
        pushReplacementPage(context: context, page: OnboardingScreen());
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Image.asset(
          "assets/images/splash_screen.png",
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Future<void> checkNavigation(BuildContext context) async {
    final onboarding = await AuthMixin.getOnboarding();
    final completeProfile = await AuthMixin.getCompeteProfile();
    final token = await _authHelper.getAuthToken();

    print("Onboarding: $onboarding, CompleteProfile: $completeProfile, Token: $token");

    if (onboarding == true) {
      if (token != null && token.isNotEmpty) {
        if (completeProfile == true) {
          pushReplacementPage(context: context, page: DashboardScreen());
        } else {
          pushReplacementPage(context: context, page: LoginScreen());
        }
      } else {
        pushReplacementPage(context: context, page: LoginScreen());
      }
    } else {
      pushReplacementPage(context: context, page: OnboardingScreen());
    }
  }
}
class AuthHelper with AuthMixin {}
