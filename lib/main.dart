import 'dart:async';

import 'package:base_flutter/helpers/app_state.dart';
import 'package:base_flutter/helpers/service_locator.dart';
import 'package:base_flutter/ui/dashboard/dashboard_screen.dart';
import 'package:base_flutter/ui/introduction_screen/intro_first_screen.dart';
import 'package:base_flutter/ui/login/login_screen.dart';
import 'package:base_flutter/ui/splash/splash_screen.dart';
import 'package:base_flutter/ui/venue_details/venue_detail_screen.dart';

import 'package:flutter/material.dart';
import 'package:app_links/app_links.dart';
import 'package:flutter/services.dart';

void main() {
  setupServices();
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BaseApp());
}

class BaseApp extends StatefulWidget {
  const BaseApp({Key? key}) : super(key: key);

  @override
  State<BaseApp> createState() => _BaseAppState();
}

class _BaseAppState extends State<BaseApp> {
  final _appState = AppState();
  late final AppLinks _appLinks;
  Uri? _initialUri;
  String? _venueId;

  @override
  void initState() {
    super.initState();
    _appLinks = AppLinks();
    _initDeepLinkHandling();
  }

  Future<void> _initDeepLinkHandling() async {
    // Handle cold start (when app is opened via deep link)
    try {
      final Uri? initialLink = await _appLinks.getInitialLink();
      if (initialLink != null) {
        _initialUri = initialLink;
        _venueId = initialLink.queryParameters['venue_id'];
      }
    } catch (e) {
      debugPrint("Error getting initial link: $e");
    }

    // Handle foreground/background deep links
    _appLinks.uriLinkStream.listen((Uri? uri) {
      if (uri != null) {
        _handleUri(uri);
      }
    });
  }

  void _handleUri(Uri uri) {
    debugPrint("Deep link received: $uri");
    setState(() {
      _venueId = uri.queryParameters['venue_id'];
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (uri.path.contains('venue-details') && _venueId != null) {
        Navigator.pushReplacementNamed(
          context,
          '/venueDetail',
          arguments: {
            'venueId': _venueId,
            'checkIn': true,
          },
        );
      } else {
        Navigator.pushReplacementNamed(context, '/dashboard');
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    final String? coldVenueId = _initialUri?.queryParameters['venue_id'];
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FutureBuilder(
        future: _appState.checkForLoginCredentials(),
        builder: (BuildContext context, AsyncSnapshot<List<String>> snapshot) {
          return (snapshot.connectionState == ConnectionState.done)
              ? _getLauncherScreen(snapshot.data)
              : Container();
        },
      ),
    );
  }

  //Returns the Starting Screen of Application based on the application journey
  //of the User.
  Widget _getLauncherScreen(List<String>? data) {
    if (data == null || data.isEmpty) {
      return Container(); // Or a loading widget if still fetching data
    }

    switch (data[0]) {
      case "onBoarding":
        return OnboardingScreen();
      case "login":
        return LoginScreen();
      case "dashboard":
        if (_venueId != null && _venueId!.isNotEmpty) {
          return VenueDetailScreen(venueId: _venueId!,checkIn: true,);
        }
        return DashboardScreen();
      default:
        return Container(); // Fallback if value doesn't match
    }
  }
}