import 'dart:async';
import 'dart:io';

import 'package:base_flutter/helpers/mixin/auth_mixin.dart';
import 'package:base_flutter/ui/common/utils.dart';
import 'package:base_flutter/ui/dashboard/dashboard_screen.dart';
import 'package:base_flutter/ui/introduction_screen/intro_first_screen.dart';
import 'package:base_flutter/ui/login/login_screen.dart';
import 'package:flutter/material.dart';

import '../venue_details/venue_detail_screen.dart';

class SplashScreen extends StatefulWidget {
  final String? venueId;
  const SplashScreen({super.key,this.venueId});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    if (Platform.isAndroid) {
      Timer(const Duration(seconds: 3), () async {
        checkNavigation(context,widget.venueId);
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

}

Future<void> checkNavigation(BuildContext context,String? deepLinking) async {
  print("deepLinking $deepLinking");
  final onboarding = await AuthMixin.getOnboarding();
  final completeProfile = await AuthMixin.getCompeteProfile();
  final token = await AuthMixin.getAuthToken();

  debugPrint("Onboarding: $onboarding, CompleteProfile: $completeProfile, Token: $token deeplinking: $deepLinking");

  if (onboarding == true) {
    if (token != null && token.isNotEmpty) {
      if (completeProfile == true) {
        if (deepLinking?.isNotEmpty == true) {
          print("getVenueId ${deepLinking}");
          // return VenueDetailScreen(venueId: venue_id);
          pushReplacementPage(context: context, page: VenueDetailScreen(venueId: deepLinking,));
        }else {
          print("getVenueIdDashboard ${deepLinking}");
          pushReplacementPage(
              context: context, page: DashboardScreen(venueId: deepLinking,));
        }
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