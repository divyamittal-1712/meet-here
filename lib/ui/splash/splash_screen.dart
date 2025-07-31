import 'dart:async';
import 'dart:io';

import 'package:base_flutter/ui/common/utils.dart';
import 'package:base_flutter/ui/introduction_screen/intro_first_screen.dart';
import 'package:flutter/material.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    if(Platform.isAndroid){
      Timer(const Duration(seconds: 3), (){
        pushReplacementPage(context: context, page: OnboardingScreen());
      });
    }else{
      Timer(const Duration(seconds: 2), (){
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
        child: Image.asset("assets/images/splash_screen.png",fit: BoxFit.cover,),
      ),
    );
  }
}
