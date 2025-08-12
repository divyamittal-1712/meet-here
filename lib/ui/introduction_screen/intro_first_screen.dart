import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/helpers/mixin/auth_mixin.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/login/login_screen.dart';
import 'package:flutter/material.dart';

import '../common/utils.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> with AuthMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      'title': 'Connect',
      'desc': 'Make new friendships in new\nlocations and venues',
      'image': 'assets/images/intro_1.png',
    },
    {
      'title': 'Explore',
      'desc': 'Stay in touch with your connections\nwherever you go',
      'image': 'assets/images/intro_2.png',
    },
    {
      'title': 'Meet',
      'desc': 'Have fun with people who share\nyour interests',
      'image': 'assets/images/intro_3.png',
    },
  ];

  void _nextPage() async {
    if (_currentPage < onboardingData.length - 1) {
      _pageController.nextPage(
          duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {
      // Navigate to home or login
      await saveOnboarding(true);
      pushReplacementAllPage(
        context: context,
        page: LoginScreen(),
      );
    }
  }

  void _skip() async {
    // Navigate to home or login
    await saveOnboarding(true);
    pushReplacementAllPage(context: context, page: LoginScreen());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _pageController,
        itemCount: onboardingData.length,
        onPageChanged: (index) => setState(() => _currentPage = index),
        itemBuilder: (context, index) {
          final data = onboardingData[index];
          return Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                data['image']!,
                fit: BoxFit.cover,
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.4),
                      Colors.pink.withOpacity(0.7)
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: _currentPage != onboardingData.length - 1
                            ? TextButton(
                                onPressed: _skip,
                                child:
                                    Text("SKIP", style: AppTextStyles.text7_18),
                              )
                            : const SizedBox
                                .shrink(), // Empty widget on last page
                      ),
                      const Spacer(),
                      Text(data['title']!,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.text7_40),
                      const SizedBox(height: 12),
                      Text(
                        data['desc']!,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.text7_18,
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          onboardingData.length,
                          (dotIndex) => AnimatedContainer(
                            duration: Duration(milliseconds: 200),
                            margin: EdgeInsets.symmetric(horizontal: 4),
                            width: _currentPage == dotIndex ? 12 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: _currentPage == dotIndex
                                  ? Colors.white
                                  : Colors.white54,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      AppButton(text: "Next", onPressed: _nextPage),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
