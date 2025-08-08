import 'package:base_flutter/helpers/mixin/auth_mixin.dart';

class AppState with AuthMixin {

  //Checks the Login/OnBoarded status of the User
  Future<List<String>> checkForLoginCredentials() async {
    String? authToken = await AuthMixin.getAuthToken();
    final onboarding = await AuthMixin.getOnboarding();
    final completeProfile = await AuthMixin.getCompeteProfile();

    // var isLoggedIn = authToken != null && authToken.isNotEmpty;
    var pageDirection = "";
    if (onboarding == true) {
      if (authToken != null && authToken.isNotEmpty) {
        if (completeProfile == true) {
          pageDirection = "dashboard";
        } else {
          pageDirection = "login";
        }
      } else {
        pageDirection = "login";
      }
    } else {
      pageDirection = "onBoarding";
    }
    return [
      pageDirection
    ];
  }

}