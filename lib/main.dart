import 'package:base_flutter/helpers/app_state.dart';
import 'package:base_flutter/helpers/service_locator.dart';
import 'package:base_flutter/ui/dashboard/dashboard_screen.dart';
import 'package:base_flutter/ui/introduction_screen/intro_first_screen.dart';
import 'package:base_flutter/ui/message/message.dart';
import 'package:base_flutter/ui/notification/notification.dart';
import 'package:base_flutter/ui/payment/payment.dart';
import 'package:base_flutter/ui/people%20at%20venue/people_at_venue.dart';
import 'package:base_flutter/ui/profile/profile_screen.dart';
import 'package:base_flutter/ui/prompt%20screen/prompt_screen.dart';
import 'package:base_flutter/ui/scan%20qr/scanqr.dart';
import 'package:base_flutter/ui/splash/splash_screen.dart';
import 'package:base_flutter/ui/subscription/subscription.dart';
import 'package:flutter/material.dart';

void main() {
  setupServices();

  runApp(const BaseApp());
}

class BaseApp extends StatefulWidget {
  const BaseApp({Key? key}) : super(key: key);

  @override
  State<BaseApp> createState() => _BaseAppState();
}

class _BaseAppState extends State<BaseApp> {
  final _appState = AppState();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FutureBuilder(
        future: _appState.checkForLoginCredentials(),
        builder: (BuildContext context, AsyncSnapshot<List<bool>> snapshot) {
          return (snapshot.connectionState == ConnectionState.done)
              ? _getLauncherScreen(snapshot.data)
              : Container();
        },
      ),
    );
  }

  //Returns the Starting Screen of Application based on the application journey
  //of the User.
  Widget _getLauncherScreen(List<bool>? data) {
    // if (data == null) return Container();
    //
    // if (data[0]) {
    //   return Container(
    //     color: Colors.white,
    //   );
    // } else {
    //   // return SplashScreen();
    //   return ProfileScreen();
    //   // return DashboardScreen();
    // }
    return SplashScreen();
  }
}
